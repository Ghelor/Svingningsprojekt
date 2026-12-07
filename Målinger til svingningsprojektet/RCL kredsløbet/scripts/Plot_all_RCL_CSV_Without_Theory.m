% Plot every CSV measurement without adding a theoretical model.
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
    plotTitle = makeRclTitle(fileName);

    if ~isempty(phaseColumns)
        layout = tiledlayout(2, 1);

        magnitudeAxes = nexttile(layout);
        plotSeries(magnitudeAxes, x, values, magnitudeColumns, columnNames);
        grid(magnitudeAxes, 'on');
        xlabel(magnitudeAxes, columnNames{1}, 'Interpreter', 'none');
        ylabel(magnitudeAxes, 'Magnitude (V)');
        title(magnitudeAxes, 'Magnitude');

        phaseAxes = nexttile(layout);
        plotSeries(phaseAxes, x, values, phaseColumns, columnNames);
        grid(phaseAxes, 'on');
        xlabel(phaseAxes, columnNames{1}, 'Interpreter', 'none');
        ylabel(phaseAxes, 'Phase (deg)');
        title(phaseAxes, 'Phase');

        title(layout, plotTitle, 'Interpreter', 'none');
    else
        axesHandle = axes;
        plotSeries(axesHandle, x, values, yColumns, columnNames);
        grid(axesHandle, 'on');
        xlabel(axesHandle, columnNames{1}, 'Interpreter', 'none');
        ylabel(axesHandle, 'Voltage (V)');
        title(axesHandle, plotTitle, 'Interpreter', 'none');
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

function plotTitle = makeRclTitle(fileName)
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
    plotTitle = 'R = 0 Ohm';
else
    plotTitle = sprintf('R = %s Ohm', match.r);
end
end
