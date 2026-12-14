function generateTransientResponseFigures(dataFolder, plotFolder, selectedGroup)
% Export one multi-panel PDF for each measured damping regime.
if nargin < 3
    selectedGroup = '';
end

specifications = {
    'underdamped', '1muF4,7mH10Ohmmåling nu med RCL i rækkefølge igen.csv', ...
        3300, 'underdamped', [1063.83, 14547.65], 10
    'underdamped', '1muF4,7mH100Ohmmåling nu med RCL i rækkefølge .csv', ...
        800, 'underdamped', [10638.30, 9979.61], 100
    'near_critical', '1muF4,7mH130Ohmmåling nu med RCL i rækkefølge .csv', ...
        2390, 'underdamped', [13829.79, 4637.13], 130
    'near_critical', '1muF4,7mH136,8Ohmmåling nu med RCL i rækkefølge .csv', ...
        1, 'underdamped', [14553.19, 985.18], 136.8
    'overdamped', '1muF4,7mH1000Ohmmåling nu med RCL i rækkefølge .csv', ...
        2600, 'overdamped', overdampedRoots(1000), 1000
    'overdamped', '1muF4,7mH150Ohmmåling nu med RCL i rækkefølge .csv', ...
        3000, 'overdamped', overdampedRoots(150), 150
    'overdamped', '1muF4,7mH200Ohmmåling nu med RCL i rækkefølge .csv', ...
        1078, 'overdamped', overdampedRoots(200), 200
    };

groups = {
    'underdamped', 'Underdamped transient responses', ...
        'transient_responses_underdamped.pdf'
    'near_critical', 'Responses near critical damping', ...
        'transient_responses_near_critical.pdf'
    'overdamped', 'Overdamped transient responses', ...
        'transient_responses_overdamped.pdf'
    };

if ~isempty(selectedGroup) && ~any(strcmp(groups(:, 1), selectedGroup))
    error('TransientTheory:InvalidGroup', ...
        'Unsupported damping group: %s', selectedGroup);
end

for groupIndex = 1:size(groups, 1)
    groupName = groups{groupIndex, 1};
    if ~isempty(selectedGroup) && ~strcmp(selectedGroup, groupName)
        continue;
    end
    responseIndices = find(strcmp(specifications(:, 1), groupName));
    responses = cell(size(responseIndices));
    for responseIndex = 1:numel(responseIndices)
        specification = specifications(responseIndices(responseIndex), :);
        responseDataFolder = dataFolder;
        csvName = specification{2};
        if ~isfile(fullfile(responseDataFolder, csvName))
            oneDriveFolder = getenv('OneDrive');
            if strcmp(csvName, ...
                    '1muF4,7mH136,8Ohmmåling nu med RCL i rækkefølge .csv') ...
                    && ~isempty(oneDriveFolder)
                responseDataFolder = fullfile(oneDriveFolder, ...
                    'Målinger til svingningsprojektet', 'RCL kredsløbet');
            end
        end
        responses{responseIndex} = readTransientResponse( ...
            responseDataFolder, specification);
    end
    exportTransientGroup(responses, groups{groupIndex, 2}, ...
        fullfile(plotFolder, groups{groupIndex, 3}));
end
end

function response = readTransientResponse(dataFolder, specification)
csvName = specification{2};
startRow = specification{3};
modelType = specification{4};
modelParameters = specification{5};
resistance = specification{6};
csvPath = fullfile(dataFolder, csvName);
if ~isfile(csvPath)
    error('TransientTheory:MissingCsv', ...
        'Could not find measurement data: %s', csvPath);
end

data = readtable(csvPath, 'VariableNamingRule', 'preserve');
if width(data) < 3 || height(data) < startRow + 1
    error('TransientTheory:InvalidCsv', ...
        'Expected time and two voltage channels from row %d in "%s".', ...
        startRow, csvPath);
end
data = data(startRow:end, :);
time = data{:, 1};
driveVoltage = data{:, 3};
measuredVoltage = data{:, 2};
validRows = isfinite(time) & isfinite(driveVoltage) & ...
    isfinite(measuredVoltage);
time = time(validRows);
driveVoltage = driveVoltage(validRows);
measuredVoltage = measuredVoltage(validRows);
if numel(time) < 2 || any(diff(time) <= 0)
    error('TransientTheory:InvalidTime', ...
        'Time values in "%s" must be finite and strictly increasing.', csvPath);
end

[largestDriveChange, driveStepIndex] = max(abs(diff(driveVoltage)));
if largestDriveChange > 0.1
    firstModelSample = driveStepIndex + 1;
    time = time(firstModelSample:end);
    measuredVoltage = measuredVoltage(firstModelSample:end);
end
modelTime = time - time(1);
[theoreticalVoltage, ~] = simulateTransientResponse( ...
    modelTime, measuredVoltage, modelType, modelParameters);
residuals = measuredVoltage - theoreticalVoltage;
totalSumSquares = sum((measuredVoltage - mean(measuredVoltage)).^2);
if totalSumSquares == 0
    rSquared = NaN;
else
    rSquared = 1 - sum(residuals.^2)/totalSumSquares;
end
measuredRange = max(measuredVoltage) - min(measuredVoltage);
if measuredRange == 0
    normalizedRmse = NaN;
else
    normalizedRmse = 100*sqrt(mean(residuals.^2))/measuredRange;
end

response = struct('resistance', resistance, 'time', modelTime, ...
    'measuredVoltage', measuredVoltage, ...
    'theoreticalVoltage', theoreticalVoltage, 'rSquared', rSquared, ...
    'normalizedRmse', normalizedRmse);
end

function exportTransientGroup(responses, groupTitle, outputPath)
responseCount = numel(responses);
figureHandle = figure('Color', 'w', 'Units', 'pixels', ...
    'Position', [100 100 1500 850]);
axesHandle = axes(figureHandle);
hold(axesHandle, 'on');
colors = lines(responseCount);

for responseIndex = 1:responseCount
    response = responses{responseIndex};
    plot(axesHandle, response.time, response.measuredVoltage, '-', ...
        'Color', colors(responseIndex, :), 'LineWidth', 1.6, ...
        'DisplayName', sprintf(['R = %.1f Ohm measured ' ...
        '(R^2 = %.3f, NRMSE = %.2f%%)'], response.resistance, ...
        response.rSquared, response.normalizedRmse));
    plot(axesHandle, response.time, response.theoreticalVoltage, '--', ...
        'Color', colors(responseIndex, :), 'LineWidth', 1.6, ...
        'DisplayName', sprintf('R = %.1f Ohm theoretical fit', ...
        response.resistance));
    fprintf('%s: R^2 = %.5f, NRMSE = %.2f%%\n', ...
        outputPath, response.rSquared, response.normalizedRmse);
end

grid(axesHandle, 'on');
set(axesHandle, 'Color', 'w', 'XColor', [0.2 0.2 0.2], ...
    'YColor', [0.2 0.2 0.2], 'GridColor', [0.84 0.86 0.88], ...
    'FontSize', 12, 'LineWidth', 1, 'TickDir', 'out', 'Box', 'off');
ylabel(axesHandle, 'Capacitor voltage (V)');
xlabel(axesHandle, 'Time relative to selected data start (s)');
xtickformat(axesHandle, '%.4f');
axesHandle.XAxis.Exponent = 0;
title(axesHandle, groupTitle, 'FontWeight', 'bold', ...
    'Color', [0.15 0.15 0.15]);
legend(axesHandle, 'Location', 'southoutside', 'NumColumns', 2, ...
    'FontSize', 9, 'Color', 'w', ...
    'TextColor', [0.2 0.2 0.2], 'Box', 'off');
exportgraphics(figureHandle, outputPath, 'ContentType', 'vector');
close(figureHandle);
fprintf('Saved grouped transient figure: %s\n', outputPath);
end

function [theoreticalVoltage, coefficients] = simulateTransientResponse( ...
    time, measuredVoltage, modelType, modelParameters)
switch modelType
    case 'underdamped'
        alpha = modelParameters(1);
        omegaD = modelParameters(2);
        basis = [exp(-alpha*time).*cos(omegaD*time), ...
            exp(-alpha*time).*sin(omegaD*time)];
    case 'overdamped'
        basis = [exp(modelParameters(1)*time), ...
            exp(modelParameters(2)*time)];
    otherwise
        error('TransientTheory:InvalidModelType', ...
            'Unsupported transient model type: %s', modelType);
end

basisNorms = vecnorm(basis, 2, 1);
scaledCoefficients = (basis./basisNorms) \ measuredVoltage;
coefficients = scaledCoefficients./basisNorms(:);
theoreticalVoltage = basis*coefficients;
end

function roots = overdampedRoots(resistance)
inductance = 4.7e-3;
capacitance = 1e-6;
alpha = resistance/(2*inductance);
omega0 = 1/sqrt(inductance*capacitance);
rootOffset = sqrt(alpha^2 - omega0^2);
roots = [-alpha + rootOffset, -alpha - rootOffset];
end
