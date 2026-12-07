% Plot every CSV measurement and overlay an RLC model when its values are known.
scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);
set(groot, 'defaultFigureColor', 'w', ...
    'defaultAxesColor', 'w', 'defaultAxesXColor', 'k', ...
    'defaultAxesYColor', 'k', 'defaultAxesGridColor', [0.5 0.5 0.5], ...
    'defaultLegendColor', 'w', 'defaultLegendTextColor', 'k', ...
    'defaultLegendEdgeColor', 'k', 'defaultTextColor', 'k');
dataFolder = fullfile(projectFolder, 'data');
csvFiles = dir(fullfile(dataFolder, '*.csv'));

if isempty(csvFiles)
    error('No CSV files found in "%s".', dataFolder);
end

for fileIndex = 1:numel(csvFiles)
    filePath = fullfile(csvFiles(fileIndex).folder, csvFiles(fileIndex).name);
    [~, fileName] = fileparts(csvFiles(fileIndex).name);

    fileId = fopen(filePath, 'r');
    if fileId == -1
        error('Could not open CSV file "%s".', filePath);
    end

    headerLineNumber = 0;
    headerLine = '';
    while ischar(headerLine)
        headerLine = fgetl(fileId);
        if ~ischar(headerLine)
            break
        end
        headerLineNumber = headerLineNumber + 1;
        headerLine = strtrim(headerLine);
        if ~isempty(headerLine) && ~startsWith(headerLine, '#')
            break
        end
    end
    fclose(fileId);

    if isempty(headerLine) || ~ischar(headerLine)
        error('No column header found in CSV file "%s".', filePath);
    end

    columnNames = strtrim(strsplit(headerLine, ','));
    values = readmatrix(filePath, 'NumHeaderLines', headerLineNumber);
    if isempty(values) || size(values, 2) ~= numel(columnNames)
        error('Unexpected data columns in CSV file "%s".', filePath);
    end

    x = values(:, 1);
    yColumns = 2:size(values, 2);
    phaseColumns = yColumns(contains(columnNames(yColumns), ...
        'phase', 'IgnoreCase', true));
    magnitudeColumns = setdiff(yColumns, phaseColumns, 'stable');

    figure('Name', fileName, 'NumberTitle', 'off', 'Color', 'w');
    [rcl, plotTitle] = parseRclValues(fileName);
    if ~rcl.available
        warning('PlotAllRclCsv:MissingRclValues', ...
            'Skipping theoretical overlay for "%s": R, L, and C are not all clear in the filename.', ...
            fileName);
    end

    if ~isempty(phaseColumns)
        layout = tiledlayout(2, 1);

        magnitudeAxes = nexttile(layout);
        plotSeries(magnitudeAxes, x, values, magnitudeColumns, columnNames);
        if rcl.available
            inputColumn = find(contains(columnNames, ...
                'Channel 1 Magnitude', 'IgnoreCase', true), 1);
            outputColumn = find(contains(columnNames, ...
                'Channel 2 Magnitude', 'IgnoreCase', true), 1);
            if ~isempty(inputColumn) && ~isempty(outputColumn)
                frequency = x;
                omega = 2*pi*frequency;
                reactance = omega*rcl.L - 1./(omega*rcl.C);
                impedance = sqrt(rcl.R^2 + reactance.^2);
                theoreticalGain = 1./(omega*rcl.C.*impedance);
                theoreticalOutput = values(:, inputColumn).*theoreticalGain;
                validRows = isfinite(frequency) & frequency > 0 & ...
                    isfinite(theoreticalOutput);
                plot(magnitudeAxes, frequency(validRows), ...
                    theoreticalOutput(validRows), 'k--', 'LineWidth', 1.5, ...
                    'DisplayName', 'Channel 2 (theory)');
                legend(magnitudeAxes, 'show', 'Interpreter', 'none', ...
                    'Location', 'best');
            end
        end
        grid(magnitudeAxes, 'on');
        xlabel(magnitudeAxes, columnNames{1}, 'Interpreter', 'none');
        ylabel(magnitudeAxes, 'Magnitude (V)');
        title(magnitudeAxes, 'Magnitude');

        phaseAxes = nexttile(layout);
        plotSeries(phaseAxes, x, values, phaseColumns, columnNames);
        if rcl.available && any(contains(columnNames(phaseColumns), ...
                'Channel 2 Phase', 'IgnoreCase', true))
            omega = 2*pi*x;
            reactance = omega*rcl.L - 1./(omega*rcl.C);
            theoreticalPhase = rad2deg(atan2(rcl.R, reactance) - pi);
            validRows = isfinite(x) & x > 0 & isfinite(theoreticalPhase);
            plot(phaseAxes, x(validRows), theoreticalPhase(validRows), ...
                'k--', 'LineWidth', 1.5, 'DisplayName', 'Channel 2 (theory)');
            legend(phaseAxes, 'show', 'Interpreter', 'none', ...
                'Location', 'best');
        end
        grid(phaseAxes, 'on');
        xlabel(phaseAxes, columnNames{1}, 'Interpreter', 'none');
        ylabel(phaseAxes, 'Phase (deg)');
        title(phaseAxes, 'Phase');

        title(layout, plotTitle, 'Interpreter', 'none');
    else
        axesHandle = axes;
        plotSeries(axesHandle, x, values, yColumns, columnNames);
        if rcl.available && numel(yColumns) >= 2 && ...
                contains(columnNames{1}, 'time', 'IgnoreCase', true)
            modelTime = x;
            inputVoltage = values(:, yColumns(1));
            capacitorVoltage = values(:, yColumns(2));
            theoreticalVoltage = simulateRclResponse( ...
                modelTime, inputVoltage, capacitorVoltage, rcl, fileName);
            if ~isempty(theoreticalVoltage)
                plot(axesHandle, modelTime, theoreticalVoltage, ...
                    'k--', 'LineWidth', 1.5, ...
                    'DisplayName', 'Channel 2 (theory)');
                legend(axesHandle, 'show', 'Interpreter', 'none', ...
                    'Location', 'best');
            end
        end
        grid(axesHandle, 'on');
        xlabel(axesHandle, columnNames{1}, 'Interpreter', 'none');
        ylabel(axesHandle, 'Voltage (V)');
        title(axesHandle, plotTitle, 'Interpreter', 'none');
    end
end

function theoreticalVoltage = simulateRclResponse(time, inputVoltage, ...
    capacitorVoltage, rcl, fileName)
validRows = isfinite(time) & isfinite(inputVoltage) & ...
    isfinite(capacitorVoltage);
time = time(validRows);
inputVoltage = inputVoltage(validRows);
capacitorVoltage = capacitorVoltage(validRows);

if numel(time) < 2 || any(diff(time) <= 0)
    warning('PlotAllRclCsv:InvalidTimeData', ...
        'Skipping theoretical transient for "%s": time values must increase.', ...
        fileName);
    theoreticalVoltage = [];
    return
end

initialSlope = (capacitorVoltage(2) - capacitorVoltage(1)) / ...
    (time(2) - time(1));
state = [capacitorVoltage(1); initialSlope];
theoreticalVoltage = zeros(size(time));
theoreticalVoltage(1) = state(1);
eigenvalues = roots([1, rcl.R/rcl.L, 1/(rcl.L*rcl.C)]);
maxRate = max(abs(eigenvalues));
equation = @(currentState, source) [currentState(2); ...
    (source - rcl.R*rcl.C*currentState(2) - currentState(1)) / ...
    (rcl.L*rcl.C)];

for sample = 1:numel(time)-1
    interval = time(sample+1) - time(sample);
    substeps = max(1, ceil(interval*maxRate/0.25));
    stepSize = interval/substeps;
    sourceChange = inputVoltage(sample+1) - inputVoltage(sample);

    for step = 1:substeps
        fraction0 = (step-1)/substeps;
        fractionMid = (step-0.5)/substeps;
        fraction1 = step/substeps;
        source0 = inputVoltage(sample) + fraction0*sourceChange;
        sourceMid = inputVoltage(sample) + fractionMid*sourceChange;
        source1 = inputVoltage(sample) + fraction1*sourceChange;

        k1 = equation(state, source0);
        k2 = equation(state + stepSize*k1/2, sourceMid);
        k3 = equation(state + stepSize*k2/2, sourceMid);
        k4 = equation(state + stepSize*k3, source1);
        state = state + stepSize*(k1 + 2*k2 + 2*k3 + k4)/6;
    end
    theoreticalVoltage(sample+1) = state(1);
end
end

function plotSeries(axesHandle, x, values, columns, columnNames)
hold(axesHandle, 'on');
for column = columns
    validRows = isfinite(x) & isfinite(values(:, column));
    plot(axesHandle, x(validRows), values(validRows, column), ...
        '-.', 'Marker', '.', 'MarkerSize', 5, ...
        'DisplayName', columnNames{column});
end
hold(axesHandle, 'off');
legend(axesHandle, 'show', 'Interpreter', 'none', 'Location', 'best');
end

function [rcl, plotTitle] = parseRclValues(fileName)
rcl = struct('available', false, 'R', NaN, 'L', NaN, 'C', NaN);
pattern = ['(?<c>[\d.,]+)\s*(?<cUnit>muF|uF|nF)' ...
    '(?<l>[\d.,]+)\s*mH(?<r>[\d]*ingen|[\d]+)\s*Ohm'];
match = regexp(fileName, pattern, 'names', 'ignorecase', 'once');

if isempty(match)
    plotTitle = fileName;
    return
end

capacitance = strrep(match.c, ',', '.');
inductance = strrep(match.l, ',', '.');
capacitanceUnit = regexprep(match.cUnit, '^muF$', 'uF', 'ignorecase');
if contains(match.r, 'ingen', 'IgnoreCase', true)
    rcl.R = 0;
    plotTitle = 'R = 0 Ohm';
else
    rcl.R = str2double(match.r);
    plotTitle = sprintf('R = %s Ohm', match.r);
end
rcl.L = str2double(inductance)*1e-3;
rcl.C = str2double(capacitance);
if contains(match.cUnit, 'nF', 'IgnoreCase', true)
    rcl.C = rcl.C*1e-9;
else
    rcl.C = rcl.C*1e-6;
end
rcl.available = isfinite(rcl.R) && rcl.R >= 0 && ...
    isfinite(rcl.L) && rcl.L > 0 && isfinite(rcl.C) && rcl.C > 0;
end
