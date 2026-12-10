% Generate the report figures for the RLC experiment.
% Run this file from any folder; paths are resolved relative to this script.

scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);
dataFolder = fullfile(projectFolder, 'data');
plotFolder = fullfile(projectFolder, 'plots');
if ~isfolder(dataFolder)
    error('RCLReportPlots:MissingDataFolder', ...
        'Could not find the measurement data folder: %s', dataFolder);
end
if ~isfolder(plotFolder)
    mkdir(plotFolder);
end

fprintf('Generating the four supplied measurement figures...\n');
generateRequestedMeasurementFigures(dataFolder, plotFolder);

set(groot, 'defaultFigureColor', 'w', ...
    'defaultAxesColor', 'w', 'defaultAxesXColor', 'k', ...
    'defaultAxesYColor', 'k', 'defaultAxesGridColor', [0.5 0.5 0.5], ...
    'defaultLegendColor', 'w', 'defaultLegendTextColor', 'k', ...
    'defaultLegendEdgeColor', 'k', 'defaultTextColor', 'k');

fprintf('Generating transient-response figures...\n');
generateTransientFigures(dataFolder, plotFolder);

fprintf('Generating network-analyzer comparison figures...\n');
generateNetworkAnalyzerFigures(dataFolder, plotFolder);

fprintf('Generating forced-response figures...\n');
generateForcedResponseFigures(dataFolder, plotFolder);

fprintf('Report figures saved to: %s\n', plotFolder);

function generateTransientFigures(dataFolder, plotFolder)
transientPlots = {
    '1muF4,7mH1000Ohmmåling nu med RCL i rækkefølge .csv', ...
        2600, 'overdamped', [-975.21, -218173.72], ...
        '17_transient_response_R1000.pdf', ...
        'Transient response: nominal R = 1000 Ohm, model R = 1030 Ohm'
    '1muF4,7mH150Ohmmåling nu med RCL i rækkefølge .csv', ...
        3000, 'overdamped', [-6366.24, -33421.00], ...
        '18_transient_response_R150.pdf', ...
        'Transient response: nominal R = 150 Ohm, model R = 187 Ohm'
    '1muF4,7mH200Ohmmåling nu med RCL i rækkefølge .csv', ...
        1078, 'overdamped', [-6742.66, -31555.22], ...
        '19_transient_response_R200.pdf', ...
        'Transient response: nominal R = 200 Ohm, model R = 180 Ohm'
    '1muF4,7mH100Ohmmåling nu med RCL i rækkefølge .csv', ...
        800, 'underdamped', [10638.30, 9979.61], ...
        '20_transient_response_R100.pdf', ...
        'Transient response: nominal R = 100 Ohm, model R = 100 Ohm'
    '1muF4,7mH130Ohmmåling nu med RCL i rækkefølge .csv', ...
        2390, 'underdamped', [13829.79, 4637.13], ...
        '21_transient_response_R130.pdf', ...
        'Transient response: nominal R = 130 Ohm, model R = 130 Ohm'
    '1muF4,7mH10Ohmmåling nu med RCL i rækkefølge igen.csv', ...
        3300, 'underdamped', [1063.83, 14547.65], ...
        '22_transient_response_R10.pdf', ...
        'Transient response: measured and model R = 10 Ohm'
    };

for plotIndex = 1:size(transientPlots, 1)
    plotTransient(dataFolder, plotFolder, transientPlots{plotIndex, :});
end

criticalCsv = '1muF4,7mH136,8Ohmmåling nu med RCL i rækkefølge .csv';
criticalDataFolder = dataFolder;
if ~isfile(fullfile(criticalDataFolder, criticalCsv))
    oneDriveFolder = getenv('OneDrive');
    if isempty(oneDriveFolder)
        error('RCLReportPlots:MissingCriticalData', ...
            ['The R = 136.8 Ohm CSV is missing from "%s" and OneDrive ' ...
            'is not configured.'], dataFolder);
    end
    criticalDataFolder = fullfile(oneDriveFolder, ...
        'Målinger til svingningsprojektet', 'RCL kredsløbet');
end
plotTransient(criticalDataFolder, plotFolder, criticalCsv, 1, ...
    'underdamped', [14553.19, 985.18], ...
    '23_transient_response_R136_8.pdf', ...
    'Near-critical response: measured R = 136.8 Ohm, model R = 136.8 Ohm');
end

function plotTransient(dataFolder, outputFolder, csvName, startRow, ...
    modelType, modelParameters, outputName, plotTitle)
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
    driveVoltage = driveVoltage(firstModelSample:end);
    measuredVoltage = measuredVoltage(firstModelSample:end);
end
modelTime = time - time(1);
[theoreticalVoltage, modelCoefficients] = simulateTransientResponse( ...
    modelTime, measuredVoltage, modelType, modelParameters);
[rSquared, normalizedRmse] = fitStatistics( ...
    theoreticalVoltage, measuredVoltage);

figure('Color', 'w', 'Units', 'pixels', 'Position', [100 100 1000 760]);
layout = tiledlayout(5, 1, 'TileSpacing', 'compact', 'Padding', 'compact');
responseAxes = nexttile(layout, 1, [4 1]);
plot(responseAxes, modelTime, driveVoltage, '-', ...
    'Color', [0.50 0.53 0.57], 'LineWidth', 0.9, ...
    'DisplayName', 'Measured input (Channel 2)');
hold(responseAxes, 'on');
plot(responseAxes, modelTime, measuredVoltage, '-', ...
    'Color', [0.12 0.36 0.62], 'LineWidth', 1.8, ...
    'DisplayName', 'Measured capacitor voltage');
plot(responseAxes, modelTime, theoreticalVoltage, '--', ...
    'Color', [0.85 0.35 0.16], 'LineWidth', 1.8, ...
    'DisplayName', 'Theoretical model');
grid(responseAxes, 'on');
set(responseAxes, 'Color', 'w', 'XColor', [0.2 0.2 0.2], ...
    'YColor', [0.2 0.2 0.2], 'GridColor', [0.84 0.86 0.88], ...
    'FontSize', 12, 'LineWidth', 1, 'TickDir', 'out', 'Box', 'off');
ylabel(responseAxes, 'Voltage (V)');
xlabel(responseAxes, 'Time relative to selected data start (s)');
xtickformat(responseAxes, '%.4f');
responseAxes.XAxis.Exponent = 0;
title(responseAxes, plotTitle, 'Interpreter', 'none', ...
    'FontWeight', 'bold', 'Color', [0.15 0.15 0.15]);
legend(responseAxes, 'Orientation', 'horizontal', ...
    'Location', 'northoutside', 'Color', 'w', ...
    'TextColor', [0.2 0.2 0.2], 'Box', 'off');

detailsAxes = nexttile(layout);
axis(detailsAxes, 'off');
text(detailsAxes, 0.01, 0.95, makeModelAnnotation(modelType, ...
    modelParameters, rSquared, normalizedRmse, modelCoefficients), ...
    'Units', 'normalized', 'VerticalAlignment', 'top', ...
    'Interpreter', 'latex', 'FontSize', 12, 'Color', [0.2 0.2 0.2]);
exportgraphics(gcf, fullfile(outputFolder, outputName), ...
    'ContentType', 'vector');
fprintf('%s: R^2 = %.5f, NRMSE = %.2f%%\n', ...
    outputName, rSquared, normalizedRmse);
fprintf('  Model coefficients: A = %.10g, B = %.10g\n', ...
    modelCoefficients(1), modelCoefficients(2));
end

function [theoreticalVoltage, modelCoefficients] = simulateTransientResponse( ...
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
        error('RCLReportPlots:InvalidModelType', ...
            'Unsupported transient model type: %s', modelType);
end

basisNorms = vecnorm(basis, 2, 1);
scaledCoefficients = (basis./basisNorms) \ measuredVoltage;
modelCoefficients = scaledCoefficients./basisNorms(:);
theoreticalVoltage = basis*modelCoefficients;
end

function annotation = makeModelAnnotation( ...
    modelType, modelParameters, rSquared, normalizedRmse, coefficients)
if strcmp(modelType, 'underdamped')
    alpha = modelParameters(1);
    omegaD = modelParameters(2);
    equation = sprintf(['$V_C(t) = e^{-%.8g t}(' ...
        '%.8g\\cos(%.8g t) %+.8g\\sin(%.8g t))\\,\\mathrm{V}$'], ...
        alpha, coefficients(1), omegaD, coefficients(2), omegaD);
    parameters = sprintf(['$A = %.8g\\,\\mathrm{V},\\quad ' ...
        'B = %.8g\\,\\mathrm{V},\\quad ' ...
        '\\omega_d = %.8g\\,\\mathrm{rad/s},\\quad ' ...
        '\\tau_d = %.8g\\,\\mathrm{s}$'], ...
        coefficients(1), coefficients(2), omegaD, 1/alpha);
elseif strcmp(modelType, 'overdamped')
    characteristicRoots = modelParameters;
    equation = sprintf(['$V_C(t) = %.8g e^{%.8g t} ' ...
        '%+.8g e^{%.8g t}\\,\\mathrm{V}$'], ...
        coefficients(1), characteristicRoots(1), ...
        coefficients(2), characteristicRoots(2));
    parameters = sprintf(['$A = %.8g\\,\\mathrm{V},\\quad ' ...
        'B = %.8g\\,\\mathrm{V},\\quad s_1 = %.8g,\\quad s_2 = %.8g' ...
        '\\,\\mathrm{s^{-1}}$'], coefficients(1), coefficients(2), ...
        characteristicRoots(1), characteristicRoots(2));
else
    error('RCLReportPlots:InvalidModelType', ...
        'Unsupported transient model type: %s', modelType);
end

annotation = {equation, parameters, ...
    sprintf('$R^2 = %.3f,\\quad \\mathrm{NRMSE} = %.1f\\%%$', ...
    rSquared, normalizedRmse)};
end

function generateNetworkAnalyzerFigures(dataFolder, plotFolder)
plotR10ChannelMagnitude(dataFolder, plotFolder);
plotNetworkResponse(dataFolder, plotFolder, ...
    '1muF4,7mH1ingenOhmmåling Måling af frekvens.csv', ...
    0, 'R = 0 Ohm');
end

function plotR10ChannelMagnitude(dataFolder, plotFolder)
data = readNetworkAnalyzerCsv(fullfile(dataFolder, ...
    '1muF4,7mH10Ohmmåling Måling af frekvens.csv'));
[frequency, channel1, channel2] = extractNetworkColumns(data);
validRows = isfinite(frequency) & frequency > 0 & ...
    isfinite(channel1) & channel1 > 0 & isfinite(channel2) & channel2 > 0;
frequency = frequency(validRows);
channel1 = channel1(validRows);
channel2 = channel2(validRows);
[~, ~, outputTheory] = rclTheory(frequency, channel2, 10);
[rSquared, normalizedRmse] = fitStatistics(outputTheory, channel1);

figure('Color', 'w');
semilogx(frequency, channel1, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', 'Channel 1 measured (response)');
hold on;
semilogx(frequency, outputTheory, 'k--', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('RLC theory (R^2 = %.3f, NRMSE = %.1f%%)', ...
    rSquared, normalizedRmse));
grid on;
xlabel('Frequency [Hz]');
ylabel('Channel 1 magnitude [V]');
title('Network analyser response: R = 10 Ohm, L = 4.7 mH, C = 1 uF');
legend('Location', 'best');
exportgraphics(gcf, fullfile(plotFolder, ...
    '06_network_analyzer_channel1_vs_theory_R10.pdf'), 'ContentType', 'vector');
fprintf('06_network_analyzer_channel1_vs_theory_R10.pdf: R^2 = %.5f, NRMSE = %.2f%%\n', ...
    rSquared, normalizedRmse);
end

function plotNetworkResponse(dataFolder, plotFolder, csvName, resistance, ...
    resistanceLabel)
data = readNetworkAnalyzerCsv(fullfile(dataFolder, csvName));
[frequency, channel1, channel2, phaseMeasured] = extractNetworkColumns(data);
validRows = isfinite(frequency) & frequency > 0 & ...
    isfinite(channel1) & channel1 > 0 & isfinite(channel2) & channel2 > 0 & ...
    isfinite(phaseMeasured);
frequency = frequency(validRows);
channel1 = channel1(validRows);
channel2 = channel2(validRows);
phaseMeasured = phaseMeasured(validRows);
[gain, phaseTheory, outputTheory] = ...
    rclTheory(frequency, channel2, resistance);
measuredGain = channel1 ./ channel2;
[gainR2, gainNrmse] = fitStatistics(gain, measuredGain);
[phaseR2, phaseNrmse] = fitStatistics(phaseTheory, phaseMeasured);

figure('Color', 'w');
semilogx(frequency, measuredGain, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('Measured |V_1/V_2| (R^2 = %.3f, NRMSE = %.1f%%)', ...
    gainR2, gainNrmse));
hold on;
semilogx(frequency, gain, 'k--', 'LineWidth', 1.8, ...
    'DisplayName', 'Theory |H_C|');
grid on;
xlabel('Frequency [Hz]');
ylabel('|V_1/V_2| [V/V]');
title(sprintf('Capacitor voltage ratio: %s, L = 4.7 mH, C = 1 uF', ...
    resistanceLabel));
legend('Location', 'best');
exportgraphics(gcf, fullfile(plotFolder, ...
    '12_capacitor_voltage_ratio_R0.pdf'), 'ContentType', 'vector');
fprintf('12_capacitor_voltage_ratio_R0.pdf: R^2 = %.5f, NRMSE = %.2f%%\n', ...
    gainR2, gainNrmse);

[voltageR2, voltageNrmse] = fitStatistics(outputTheory, channel1);
figure('Color', 'w');
semilogx(frequency, channel1, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', 'Channel 1 measured (response)');
hold on;
semilogx(frequency, outputTheory, 'k--', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('Channel 2 x |H_C| (R^2 = %.3f, NRMSE = %.1f%%)', ...
    voltageR2, voltageNrmse));
grid on;
xlabel('Frequency [Hz]');
ylabel('Voltage [V]');
title(sprintf('Capacitor voltage: %s, L = 4.7 mH, C = 1 uF', ...
    resistanceLabel));
legend('Location', 'best');
exportgraphics(gcf, fullfile(plotFolder, ...
    '13_capacitor_voltage_R0.pdf'), 'ContentType', 'vector');
fprintf('13_capacitor_voltage_R0.pdf: R^2 = %.5f, NRMSE = %.2f%%\n', ...
    voltageR2, voltageNrmse);

figure('Color', 'w');
semilogx(frequency, phaseMeasured, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('Measured phase (R^2 = %.3f, NRMSE = %.1f%%)', ...
    phaseR2, phaseNrmse));
hold on;
semilogx(frequency, phaseTheory, 'k--', 'LineWidth', 1.8, ...
    'DisplayName', 'Theory (analyser sign convention)');
grid on;
xlabel('Frequency [Hz]');
ylabel('Phase [deg]');
title(sprintf('Phase response: %s, L = 4.7 mH, C = 1 uF', resistanceLabel));
legend('Location', 'best');
exportgraphics(gcf, fullfile(plotFolder, ...
    '14_phase_response_R0.pdf'), 'ContentType', 'vector');
fprintf('14_phase_response_R0.pdf: R^2 = %.5f, NRMSE = %.2f%%\n', ...
    phaseR2, phaseNrmse);
end

function data = readNetworkAnalyzerCsv(csvPath)
if ~isfile(csvPath)
    error('NetworkAnalyzerTheory:MissingCsv', ...
        'Could not find network-analyser data: %s', csvPath);
end
data = readtable(csvPath, 'FileType', 'text', ...
    'VariableNamingRule', 'preserve');
end

function [frequency, channel1, channel2, phase] = extractNetworkColumns(data)
names = data.Properties.VariableNames;
frequencyColumn = find(contains(names, 'Frequency', 'IgnoreCase', true), 1);
channel1Column = find(contains(names, 'Channel 1 Magnitude', ...
    'IgnoreCase', true), 1);
channel2Column = find(contains(names, 'Channel 2 Magnitude', ...
    'IgnoreCase', true), 1);
phaseColumn = find(contains(names, 'Phase', 'IgnoreCase', true), 1);
if isempty(frequencyColumn) || isempty(channel1Column) || ...
        isempty(channel2Column) || isempty(phaseColumn)
    error('NetworkAnalyzerTheory:MissingColumns', ...
        'Expected frequency, both channel magnitudes, and a phase column.');
end
frequency = data{:, frequencyColumn};
channel1 = data{:, channel1Column};
channel2 = data{:, channel2Column};
phase = data{:, phaseColumn};
end

function [gain, phase, outputTheory] = rclTheory(frequency, ...
    inputMagnitude, resistance)
inductance = 4.7e-3;
capacitance = 1e-6;
omega = 2*pi*frequency;
reactance = omega*inductance - 1./(omega*capacitance);
impedanceMagnitude = sqrt(resistance.^2 + reactance.^2);
gain = 1./(omega*capacitance.*impedanceMagnitude);
phaseTheory = -pi/2 - atan2(reactance, resistance);
phase = -phaseTheory*180/pi;
outputTheory = inputMagnitude.*gain;
end

function generateForcedResponseFigures(dataFolder, plotFolder)
plotForcedResponse(dataFolder, plotFolder, ...
    '1muF4,7mH10Ohmmåling Måling af frekvens.csv', ...
    10, true, '10_bode_magnitude_R10_channel_comparison.pdf', false);
plotInductorResponseFit(dataFolder, plotFolder, ...
    ['1muF4,7mH1000Ohmmåling nu med RCL i rækkefølge  ' ...
    'network med phase og vinkelfrekvens channel 2.csv'], ...
    1000, '15_bode_magnitude_R1000_channel_comparison.pdf', ...
    '16_phase_response_R1000_channel_comparison.pdf');
end

function plotForcedResponse(dataFolder, plotFolder, csvName, resistance, ...
    plotPhase, outputName, compareResistance)
csvPath = fullfile(dataFolder, csvName);
if ~isfile(csvPath)
    error('ForcedResponse:MissingCsv', ...
        'Could not find network-analyzer data: %s', csvPath);
end
data = readtable(csvPath, 'FileType', 'text', ...
    'VariableNamingRule', 'preserve');
frequencyColumn = find(contains(data.Properties.VariableNames, ...
    'Frequency', 'IgnoreCase', true), 1);
channel1Column = find(contains(data.Properties.VariableNames, ...
    'Channel 1 Magnitude (V)', 'IgnoreCase', true), 1);
channel2Column = find(contains(data.Properties.VariableNames, ...
    'Channel 2 Magnitude (V)', 'IgnoreCase', true), 1);
phaseColumn = find(contains(data.Properties.VariableNames, ...
    'Phase', 'IgnoreCase', true), 1);
if isempty(frequencyColumn) || isempty(channel1Column) || ...
        isempty(channel2Column)
    error('ForcedResponse:MissingColumn', ...
        'Expected frequency and both channel magnitude columns in "%s".', csvPath);
end

frequency = data{:, frequencyColumn};
channel1Magnitude = data{:, channel1Column};
channel2Magnitude = data{:, channel2Column};
relativeChannels = readRelativeChannels(csvPath);
if isequal(relativeChannels, [false true])
    measuredVoltage = channel1Magnitude;
    inputVoltage = channel1Magnitude .* channel2Magnitude;
elseif isequal(relativeChannels, [true false])
    measuredVoltage = channel1Magnitude .* channel2Magnitude;
    inputVoltage = channel2Magnitude;
else
    error('ForcedResponse:UnexpectedRelativeChannels', ...
        'Expected exactly one relative channel in "%s".', csvPath);
end
if plotPhase && isempty(phaseColumn)
    error('ForcedResponse:MissingPhase', ...
        'No phase column was found in "%s".', csvPath);
end
if plotPhase
    phaseMeasured = data{:, phaseColumn};
    validRows = isfinite(frequency) & frequency > 0 & ...
        isfinite(channel1Magnitude) & channel1Magnitude > 0 & ...
        isfinite(channel2Magnitude) & channel2Magnitude > 0 & ...
        isfinite(measuredVoltage) & measuredVoltage > 0 & ...
        isfinite(inputVoltage) & inputVoltage > 0 & ...
        isfinite(phaseMeasured);
    phaseMeasured = phaseMeasured(validRows);
else
    validRows = isfinite(frequency) & frequency > 0 & ...
        isfinite(channel1Magnitude) & channel1Magnitude > 0 & ...
        isfinite(channel2Magnitude) & channel2Magnitude > 0 & ...
        isfinite(measuredVoltage) & measuredVoltage > 0 & ...
        isfinite(inputVoltage) & inputVoltage > 0;
end
frequency = frequency(validRows);
measuredVoltage = measuredVoltage(validRows);
inputVoltage = inputVoltage(validRows);
if isempty(frequency)
    error('ForcedResponse:NoValidData', ...
        'No valid measurements were found in "%s".', csvPath);
end
[frequency, sortOrder] = sort(frequency);
measuredVoltage = measuredVoltage(sortOrder);
inputVoltage = inputVoltage(sortOrder);
if plotPhase
    phaseMeasured = phaseMeasured(sortOrder);
end

inductance = 4.7e-3;
capacitance = 1e-6;
omega = 2*pi*frequency;
omega0 = 1/sqrt(inductance*capacitance);
naturalFrequency = omega0/(2*pi);
reactance = omega*inductance - 1./(omega*capacitance);
theoreticalVoltageForResistance = @(candidateResistance) inputVoltage ./ ...
    (omega*capacitance.*sqrt(candidateResistance.^2 + reactance.^2));
theoreticalVoltage = theoreticalVoltageForResistance(resistance);
[voltageR2, voltageNrmse] = fitStatistics(theoreticalVoltage, measuredVoltage);
if compareResistance
    resistanceOptions = [10 100];
    candidateSse = zeros(size(resistanceOptions));
    for candidateIndex = 1:numel(resistanceOptions)
        candidateVoltage = theoreticalVoltageForResistance( ...
            resistanceOptions(candidateIndex));
        candidateSse(candidateIndex) = ...
            sum((measuredVoltage - candidateVoltage).^2);
        [candidateR2, candidateNrmse] = ...
            fitStatistics(candidateVoltage, measuredVoltage);
        fprintf('Candidate R = %g Ohm: R^2 = %.4f, NRMSE = %.2f%%\n', ...
            resistanceOptions(candidateIndex), candidateR2, candidateNrmse);
    end
    [~, selectedIndex] = min(candidateSse);
    comparisonResistance = resistanceOptions(selectedIndex);
    comparisonVoltage = ...
        theoreticalVoltageForResistance(comparisonResistance);
    [comparisonR2, comparisonNrmse] = ...
        fitStatistics(comparisonVoltage, measuredVoltage);
end
if naturalFrequency < frequency(1) || naturalFrequency > frequency(end)
    error('ForcedResponse:FrequencyOutsideData', ...
        'The measured frequency range in "%s" does not include f0.', csvPath);
end

figure('Color', 'w');
semilogx(frequency, measuredVoltage, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', 'Measured voltage magnitude (V)');
hold on;
semilogx(frequency, theoreticalVoltage, 'k--', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('Theory, R = %g Ohm (R^2 = %.3f, NRMSE = %.1f%%)', ...
    resistance, voltageR2, voltageNrmse));
if compareResistance
    semilogx(frequency, comparisonVoltage, '--', 'Color', [0.85 0.33 0.1], ...
        'LineWidth', 1.8, ...
        'DisplayName', sprintf( ...
        'Selected model, R = %g Ohm (R^2 = %.3f, NRMSE = %.1f%%)', ...
        comparisonResistance, comparisonR2, comparisonNrmse));
end
xline(naturalFrequency, 'k:', sprintf('f_0 = %.1f Hz', naturalFrequency), ...
    'LabelVerticalAlignment', 'middle', 'HandleVisibility', 'off');
grid on;
xlabel('Frequency [Hz]');
ylabel('Capacitor voltage magnitude [V]');
if compareResistance
    title(sprintf(['Forced response: nominal R = %g Ohm, selected model ' ...
        'R = %g Ohm, L = 4.7 mH, C = 1 uF'], ...
        resistance, comparisonResistance));
else
    title(sprintf('Forced response: R = %g Ohm, L = 4.7 mH, C = 1 uF', ...
        resistance));
end
legend('Location', 'best');
set(gca, 'Color', 'w', 'XColor', 'k', 'YColor', 'k');
exportgraphics(gcf, fullfile(plotFolder, outputName), ...
    'ContentType', 'vector');
fprintf(['%s: R = %g Ohm, f0 = %.2f Hz, measured range = %.4f-%.4f V, ' ...
    'R^2 = %.4f, NRMSE = %.2f%%\n'], ...
    outputName, resistance, naturalFrequency, ...
    min(measuredVoltage), max(measuredVoltage), voltageR2, voltageNrmse);
if compareResistance
    fprintf(['Selected comparison R = %g Ohm: R^2 = %.4f, ' ...
        'NRMSE = %.2f%%\n'], ...
        comparisonResistance, comparisonR2, comparisonNrmse);
end

if plotPhase
    theoreticalPhase = (-pi/2 - atan2(reactance, resistance))*180/pi;
    theoreticalPhase = -theoreticalPhase;
    [phaseR2, phaseNrmse] = fitStatistics(theoreticalPhase, phaseMeasured);
    figure('Color', 'w');
    semilogx(frequency, phaseMeasured, 'b-', 'LineWidth', 1.8, ...
        'DisplayName', sprintf('Measured phase (R^2 = %.3f, NRMSE = %.1f%%)', ...
        phaseR2, phaseNrmse));
    hold on;
    semilogx(frequency, theoreticalPhase, '--', ...
        'Color', [0.8 0.1 0.65], 'LineWidth', 2.2, ...
        'DisplayName', 'RLC theory (analyzer sign convention)');
    xline(naturalFrequency, 'k:', ...
        sprintf('f_0 = %.1f Hz', naturalFrequency), ...
        'LabelVerticalAlignment', 'middle', 'HandleVisibility', 'off');
    grid on;
    xlabel('Frequency [Hz]');
    ylabel('Phase [deg]');
    title('Forced-response phase: R = 10 Ohm, L = 4.7 mH, C = 1 uF');
    legend('Location', 'best');
    exportgraphics(gcf, fullfile(plotFolder, ...
        '11_phase_response_R10_with_theory.pdf'), 'ContentType', 'vector');
    fprintf('11_phase_response_R10_with_theory.pdf: R^2 = %.4f, NRMSE = %.2f%%\n', ...
        phaseR2, phaseNrmse);
end
end

function plotInductorResponseFit(dataFolder, plotFolder, csvName, ...
    nominalResistance, outputName, phaseOutputName)
csvPath = fullfile(dataFolder, csvName);
if ~isfile(csvPath)
    error('ForcedResponse:MissingCsv', ...
        'Could not find network-analyzer data: %s', csvPath);
end
data = readtable(csvPath, 'FileType', 'text', ...
    'VariableNamingRule', 'preserve');
names = data.Properties.VariableNames;
frequencyColumn = find(contains(names, 'Frequency', 'IgnoreCase', true), 1);
magnitudeColumn = find(contains(names, 'Channel 1 Magnitude (V)', ...
    'IgnoreCase', true), 1);
phaseColumn = find(contains(names, 'Phase', 'IgnoreCase', true), 1);
relativeChannels = readRelativeChannels(csvPath);
if isempty(frequencyColumn) || isempty(magnitudeColumn) || ...
        isempty(phaseColumn)
    error('ForcedResponse:MissingColumn', ...
        'Expected frequency, Channel 1 magnitude, and phase in "%s".', csvPath);
end
if ~isequal(relativeChannels, [true false])
    error('ForcedResponse:UnexpectedRelativeChannels', ...
        'Expected Channel 1 to be relative and Channel 2 absolute in "%s".', ...
        csvPath);
end

frequency = data{:, frequencyColumn};
measuredMagnitude = data{:, magnitudeColumn};
measuredPhase = data{:, phaseColumn};
validRows = isfinite(frequency) & frequency > 0 & ...
    isfinite(measuredMagnitude) & measuredMagnitude > 0 & ...
    isfinite(measuredPhase);
frequency = frequency(validRows);
measuredMagnitude = measuredMagnitude(validRows);
measuredPhase = measuredPhase(validRows);
if isempty(frequency)
    error('ForcedResponse:NoValidData', ...
        'No valid measurements were found in "%s".', csvPath);
end
[frequency, sortOrder] = sort(frequency);
measuredMagnitude = measuredMagnitude(sortOrder);
measuredPhase = measuredPhase(sortOrder);

inductance = 4.7e-3;
capacitance = 1e-6;
omega = 2*pi*frequency;
magnitudeRange = max(measuredMagnitude) - min(measuredMagnitude);
bestScore = Inf;
for candidateResistance = 1:0.1:200
    [candidateMagnitude, candidatePhase] = inductorOutputResponse( ...
        omega, candidateResistance, inductance, capacitance);
    candidateGain = sum(measuredMagnitude.*candidateMagnitude) / ...
        sum(candidateMagnitude.^2);
    phaseDifference = wrapPhase(measuredPhase - candidatePhase);
    candidatePhaseOffset = atan2d( ...
        mean(sind(phaseDifference)), mean(cosd(phaseDifference)));
    phaseResidual = wrapPhase(phaseDifference - candidatePhaseOffset);
    magnitudeRmse = sqrt(mean( ...
        (measuredMagnitude - candidateGain*candidateMagnitude).^2));
    phaseRmse = sqrt(mean(phaseResidual.^2));
    score = (magnitudeRmse/magnitudeRange)^2 + (phaseRmse/180)^2;
    if score < bestScore
        bestScore = score;
        effectiveResistance = candidateResistance;
        gain = candidateGain;
        phaseOffset = candidatePhaseOffset;
        fittedPhaseRmse = phaseRmse;
    end
end

[modelMagnitude, modelPhase] = inductorOutputResponse( ...
    omega, effectiveResistance, inductance, capacitance);
fittedMagnitude = gain*modelMagnitude;
[magnitudeR2, magnitudeNrmse] = ...
    fitStatistics(fittedMagnitude, measuredMagnitude);
phaseResidual = wrapPhase( ...
    measuredPhase - modelPhase - phaseOffset);
fittedPhaseRmse = sqrt(mean(phaseResidual.^2));
smoothFrequency = logspace(log10(min(frequency)), ...
    log10(max(frequency)), 500);
[smoothMagnitude, smoothPhase] = inductorOutputResponse( ...
    2*pi*smoothFrequency, effectiveResistance, inductance, capacitance);

figure('Color', 'w', 'Position', [100 100 1000 650]);
semilogx(frequency, measuredMagnitude, 'o', ...
    'Color', [0.1 0.35 0.75], 'MarkerSize', 4, ...
    'DisplayName', 'Measured transfer magnitude');
hold on;
semilogx(smoothFrequency, gain*smoothMagnitude, 'k-', 'LineWidth', 2, ...
    'DisplayName', sprintf( ...
    'Inductor-output fit (R_{eff} = %.1f Ohm, R^2 = %.3f, NRMSE = %.2f%%)', ...
    effectiveResistance, magnitudeR2, magnitudeNrmse));
xline(1/(2*pi*sqrt(inductance*capacitance)), 'k:', 'f_0', ...
    'LabelVerticalAlignment', 'middle', 'HandleVisibility', 'off');
grid on;
xlabel('Frequency [Hz]');
ylabel('Transfer magnitude [V/V]');
title(sprintf(['Inductor-output RLC fit (measurement labelled ' ...
    'R = %g Ohm)'], nominalResistance));
legend('Location', 'best');
set(gca, 'Color', 'w', 'XColor', 'k', 'YColor', 'k');
exportgraphics(gcf, fullfile(plotFolder, outputName), ...
    'ContentType', 'vector');

figure('Color', 'w', 'Position', [100 100 1000 650]);
semilogx(frequency, measuredPhase, 'o', ...
    'Color', [0.1 0.35 0.75], 'MarkerSize', 4, ...
    'DisplayName', 'Measured phase');
hold on;
semilogx(smoothFrequency, wrapPhase(smoothPhase + phaseOffset), ...
    'k-', 'LineWidth', 2, ...
    'DisplayName', sprintf( ...
    'Inductor-output fit (R_{eff} = %.1f Ohm, phase RMSE = %.2f deg)', ...
    effectiveResistance, fittedPhaseRmse));
xline(1/(2*pi*sqrt(inductance*capacitance)), 'k:', 'f_0', ...
    'LabelVerticalAlignment', 'middle', 'HandleVisibility', 'off');
grid on;
xlabel('Frequency [Hz]');
ylabel('Phase [deg]');
title(sprintf(['Inductor-output RLC phase fit (measurement labelled ' ...
    'R = %g Ohm)'], nominalResistance));
legend('Location', 'best');
set(gca, 'Color', 'w', 'XColor', 'k', 'YColor', 'k');
exportgraphics(gcf, fullfile(plotFolder, phaseOutputName), ...
    'ContentType', 'vector');
fprintf(['%s: nominal R = %g Ohm, fitted R_eff = %.1f Ohm, ' ...
    'gain = %.4f, phase offset = %.2f deg, R^2 = %.4f, ' ...
    'NRMSE = %.2f%%, phase RMSE = %.2f deg\n'], ...
    outputName, nominalResistance, effectiveResistance, gain, ...
    phaseOffset, magnitudeR2, magnitudeNrmse, fittedPhaseRmse);
end

function [magnitude, phase] = inductorOutputResponse( ...
    omega, resistance, inductance, capacitance)
denominatorReal = 1 - omega.^2*inductance*capacitance;
denominatorImaginary = omega*resistance*capacitance;
magnitude = omega.^2*inductance*capacitance ./ ...
    hypot(denominatorReal, denominatorImaginary);
phase = atan2(denominatorImaginary, -denominatorReal)*180/pi;
end

function phase = wrapPhase(phase)
phase = mod(phase + 180, 360) - 180;
end

function relativeChannels = readRelativeChannels(csvPath)
fileId = fopen(csvPath, 'r');
if fileId < 0
    error('ForcedResponse:UnreadableCsv', ...
        'Could not open network-analyzer data: %s', csvPath);
end
fileCleanup = onCleanup(@() fclose(fileId));
relativeChannels = false(1, 2);
seenChannels = false(1, 2);
currentChannel = 0;
while true
    line = fgetl(fileId);
    if ~ischar(line) || startsWith(line, 'Frequency ')
        break;
    end
    channelToken = regexp(line, '^#Channel:\s*Channel\s+([12])$', ...
        'tokens', 'once');
    if ~isempty(channelToken)
        currentChannel = str2double(channelToken{1});
        continue;
    end
    relativeToken = regexp(line, '^#Relative:\s*(yes|no)$', ...
        'tokens', 'once');
    if ~isempty(relativeToken) && currentChannel > 0
        relativeChannels(currentChannel) = strcmpi(relativeToken{1}, 'yes');
        seenChannels(currentChannel) = true;
    end
end
if ~all(seenChannels)
    error('ForcedResponse:MissingRelativeMetadata', ...
        'Could not determine whether both channels are relative in "%s".', ...
        csvPath);
end
end

function [rSquared, normalizedRmse] = fitStatistics(theoretical, measured)
validRows = isfinite(theoretical) & isfinite(measured);
theoretical = theoretical(validRows);
measured = measured(validRows);
residuals = measured - theoretical;
totalSumSquares = sum((measured - mean(measured)).^2);
if totalSumSquares == 0
    rSquared = NaN;
else
    rSquared = 1 - sum(residuals.^2)/totalSumSquares;
end
measuredRange = max(measured) - min(measured);
if measuredRange == 0
    normalizedRmse = NaN;
else
    normalizedRmse = 100*sqrt(mean(residuals.^2))/measuredRange;
end
end

function generateRequestedMeasurementFigures(dataFolder, plotFolder)
sweepCsvNames = {
    '1muF4,7mH10Ohmmåling nu med RCL i rækkefølge  sweep.csv'
    ['1muF4,7mH10Ohmmåling nu med RCL i rækkefølge  ' ...
    'sweep op til 5 Khz den anden var 2.5.csv']
    '1muF4,7mH10Ohmmåling sweep med højere frekvens.csv'
    };
sweepOutputNames = {
    'rcl_sweep_2_5kHz_R10_with_theory.pdf'
    'rcl_sweep_5kHz_R10_with_theory.pdf'
    'rcl_sweep_10kHz_R10_with_theory.pdf'
    };
for csvIndex = 1:numel(sweepCsvNames)
    plotRawMeasurement(dataFolder, plotFolder, sweepCsvNames{csvIndex}, ...
        sweepOutputNames{csvIndex});
end

plotMeasuredSweepSignals(dataFolder, plotFolder, ...
    ['1muF4,7mH10Ohmmåling nu med RCL i rækkefølge  ' ...
    'sweep op til 5 Khz den anden var 2.5.csv']);
plotNetworkAnalyzerMeasurement(dataFolder, plotFolder, ...
    ['1muF4,7mH1000Ohmmåling nu med RCL i rækkefølge  ' ...
    'network med phase og vinkelfrekvens.csv']);
end

function plotRawMeasurement(dataFolder, plotFolder, csvName, outputName)
csvPath = fullfile(dataFolder, csvName);
[columnNames, values] = readMeasurementCsv(csvPath);
if size(values, 2) ~= numel(columnNames) || size(values, 2) < 3
    error('RCLReportPlots:InvalidMeasurementCsv', ...
        'Expected a time column and at least two channels in "%s".', csvPath);
end

[~, fileName] = fileparts(csvName);
time = values(:, 1);
theoreticalVoltage = simulateSweepCapacitorResponse( ...
    time, values(:, 3), values(:, 2), 10, 4.7e-3, 1e-6);
[rSquared, normalizedRmse] = fitStatistics( ...
    theoreticalVoltage, values(:, 2));

figure('Name', fileName, 'NumberTitle', 'off', 'Color', 'w', ...
    'Units', 'pixels', 'Position', [100 100 1000 760]);
layout = tiledlayout(5, 1, 'TileSpacing', 'compact', 'Padding', 'compact');
axesHandle = nexttile(layout, 1, [4 1]);
plot(axesHandle, time, values(:, 3), '-', ...
    'Color', [0.50 0.53 0.57], 'LineWidth', 0.9, ...
    'DisplayName', 'Measured input (Channel 2)');
hold(axesHandle, 'on');
plot(axesHandle, time, values(:, 2), '-', ...
    'Color', [0.12 0.36 0.62], 'LineWidth', 1.8, ...
    'DisplayName', 'Measured capacitor voltage (Channel 1)');
plot(axesHandle, time, theoreticalVoltage, '--', ...
    'Color', [0.85 0.35 0.16], 'LineWidth', 1.8, ...
    'DisplayName', 'Theoretical capacitor voltage');
hold(axesHandle, 'off');
grid(axesHandle, 'on');
set(axesHandle, 'Color', 'w', 'XColor', [0.2 0.2 0.2], ...
    'YColor', [0.2 0.2 0.2], 'GridColor', [0.84 0.86 0.88], ...
    'FontSize', 12, 'LineWidth', 1, 'TickDir', 'out', 'Box', 'off');
xlabel(axesHandle, columnNames{1}, 'Interpreter', 'none');
ylabel(axesHandle, 'Voltage (V)');
title(axesHandle, 'R = 10 Ohm: measured sweep and theoretical response', ...
    'FontWeight', 'bold', 'Color', [0.15 0.15 0.15]);
legend(axesHandle, 'Orientation', 'horizontal', ...
    'Location', 'northoutside', 'Color', 'w', ...
    'TextColor', [0.2 0.2 0.2], 'Box', 'off');
if contains(outputName, '5kHz', 'IgnoreCase', true)
    xlim(axesHandle, [-0.06 0.06]);
elseif contains(outputName, '10kHz', 'IgnoreCase', true)
    xlim(axesHandle, [0 0.10]);
end

detailsAxes = nexttile(layout);
axis(detailsAxes, 'off');
text(detailsAxes, 0.01, 0.95, {
    '$LC\ddot V_C+RC\dot V_C+V_C=V_{\mathrm{in}}$'
    '$R=10\,\mathrm{Ohm},\quad L=4.7\,\mathrm{mH},\quad C=1\,\mathrm{\mu F}$'
    sprintf('$R^2=%.3f,\quad \\mathrm{NRMSE}=%.2f\\%%$', ...
        rSquared, normalizedRmse)
    }, 'Units', 'normalized', 'VerticalAlignment', 'top', ...
    'Interpreter', 'latex', 'FontSize', 12, 'Color', [0.2 0.2 0.2]);

exportgraphics(gcf, fullfile(plotFolder, ...
    outputName), 'ContentType', 'vector');
fprintf('%s: R^2 = %.5f, NRMSE = %.2f%%\n', ...
    fileName, rSquared, normalizedRmse);
end

function theoreticalVoltage = simulateSweepCapacitorResponse( ...
    time, inputVoltage, measuredOutput, resistance, inductance, capacitance)
time = time(:);
inputVoltage = inputVoltage(:);
measuredOutput = measuredOutput(:);
if numel(time) < 2 || numel(inputVoltage) ~= numel(time) || ...
        numel(measuredOutput) ~= numel(time) || ...
        any(~isfinite(time)) || any(~isfinite(inputVoltage)) || ...
        any(~isfinite(measuredOutput)) || any(diff(time) <= 0)
    error('RCLReportPlots:InvalidSweepData', ...
        'Sweep time and voltage channels must be finite and time increasing.');
end

systemMatrix = [0 1; -1/(inductance*capacitance), ...
    -resistance/inductance];
inputVector = [0; 1/(inductance*capacitance)];
zeroInput = zeros(size(inputVoltage));
forcedResponse = integrateRclInput(time, inputVoltage, ...
    systemMatrix, inputVector, [0; 0]);
initialVoltageResponse = integrateRclInput(time, zeroInput, ...
    systemMatrix, inputVector, [1; 0]);
initialDerivativeResponse = integrateRclInput(time, zeroInput, ...
    systemMatrix, inputVector, [0; 1]);

fitSampleCount = min(numel(time), max(20, ceil(0.05*numel(time))));
initialStateBasis = [initialVoltageResponse(1:fitSampleCount, 1), ...
    initialDerivativeResponse(1:fitSampleCount, 1)];
basisScales = vecnorm(initialStateBasis, 2, 1);
if any(basisScales == 0)
    error('RCLReportPlots:InvalidInitialStateFit', ...
        'Could not estimate the sweep model initial state.');
end
scaledState = (initialStateBasis./basisScales) \ ...
    (measuredOutput(1:fitSampleCount) - ...
    forcedResponse(1:fitSampleCount, 1));
initialState = scaledState./basisScales(:);
theoreticalVoltage = forcedResponse(:, 1) + ...
    initialVoltageResponse(:, 1)*initialState(1) + ...
    initialDerivativeResponse(:, 1)*initialState(2);
end

function stateHistory = integrateRclInput( ...
    time, inputVoltage, systemMatrix, inputVector, initialState)
stateHistory = zeros(numel(time), 2);
stateHistory(1, :) = initialState(:).';
for sampleIndex = 1:numel(time)-1
    step = time(sampleIndex+1) - time(sampleIndex);
    inputStart = inputVoltage(sampleIndex);
    inputMiddle = (inputStart + inputVoltage(sampleIndex+1))/2;
    inputEnd = inputVoltage(sampleIndex+1);
    state = stateHistory(sampleIndex, :).';
    k1 = systemMatrix*state + inputVector*inputStart;
    k2 = systemMatrix*(state + step*k1/2) + inputVector*inputMiddle;
    k3 = systemMatrix*(state + step*k2/2) + inputVector*inputMiddle;
    k4 = systemMatrix*(state + step*k3) + inputVector*inputEnd;
    stateHistory(sampleIndex+1, :) = ...
        (state + step*(k1 + 2*k2 + 2*k3 + k4)/6).';
end
end

function plotMeasuredSweepSignals(dataFolder, plotFolder, csvName)
csvPath = fullfile(dataFolder, csvName);
[~, values] = readMeasurementCsv(csvPath);
if size(values, 2) < 3
    error('RCLReportPlots:InvalidMeasurementCsv', ...
        'Expected time and two voltage channels in "%s".', csvPath);
end

time = values(:, 1);
time = time - time(1);
figure('Name', 'Measured Sweep Signals', 'NumberTitle', 'off', ...
    'Color', 'w');
plot(time, values(:, 3), 'DisplayName', 'Input Voltage (Channel 2)');
hold on;
plot(time, values(:, 2), 'DisplayName', 'Capacitor Voltage (Channel 1)');
hold off;
xlabel('Time [s]');
ylabel('Voltage [V]');
title('Measured Sweep Signals');
grid on;
legend('Location', 'best');
styleMeasurementAxes(gca);
exportgraphics(gcf, fullfile(plotFolder, ...
    '01_measured_sweep_signals_R10.pdf'), 'ContentType', 'vector');
end

function plotNetworkAnalyzerMeasurement(dataFolder, plotFolder, csvName)
csvPath = fullfile(dataFolder, csvName);
[columnNames, values] = readMeasurementCsv(csvPath);
if size(values, 2) < 4
    error('RCLReportPlots:InvalidNetworkAnalyzerCsv', ...
        'Expected frequency, two magnitudes, and phase in "%s".', csvPath);
end

validRows = isfinite(values(:, 1)) & values(:, 1) > 0 & ...
    isfinite(values(:, 2)) & values(:, 2) > 0 & ...
    isfinite(values(:, 3)) & values(:, 3) > 0 & ...
    isfinite(values(:, 4));
values = values(validRows, :);
[frequency, sortOrder] = sort(values(:, 1));
values = values(sortOrder, :);
inductance = 4.7e-3;
capacitance = 1e-6;
resistance = 1000;
omega0 = 1/sqrt(inductance*capacitance);
dampingRatio = resistance/2*sqrt(capacitance/inductance);
omega = 2*pi*frequency;
theoreticalPhase = atan2d( ...
    2*dampingRatio*omega0.*omega, omega0^2 - omega.^2);

figure('Name', 'R = 1000 Ohm network measurement', ...
    'NumberTitle', 'off', 'Color', 'w');
layout = tiledlayout(2, 1);
magnitudeAxes = nexttile(layout);
plotMeasurementSeries(magnitudeAxes, frequency, values, [2 3], ...
    columnNames);
grid(magnitudeAxes, 'on');
xlabel(magnitudeAxes, columnNames{1}, 'Interpreter', 'none');
ylabel(magnitudeAxes, 'Magnitude (V)');
title(magnitudeAxes, 'Magnitude');
styleMeasurementAxes(magnitudeAxes);

phaseAxes = nexttile(layout);
plot(phaseAxes, frequency, values(:, 4), '-.', ...
    'Marker', '.', 'MarkerSize', 5, ...
    'DisplayName', columnNames{4});
hold(phaseAxes, 'on');
plot(phaseAxes, frequency, theoreticalPhase, '--', ...
    'Color', [0.8 0.1 0.65], 'LineWidth', 2.2, ...
    'DisplayName', 'Theory (R = 1000 Ohm)');
hold(phaseAxes, 'off');
grid(phaseAxes, 'on');
xlabel(phaseAxes, columnNames{1}, 'Interpreter', 'none');
ylabel(phaseAxes, 'Phase (deg)');
title(phaseAxes, 'Phase');
legend(phaseAxes, 'show', 'Interpreter', 'none', 'Location', 'best');
styleMeasurementAxes(phaseAxes);

layoutTitle = title(layout, ...
    'R = 1000 Ohm, L = 4.7 mH, C = 1 uF', 'Interpreter', 'none');
set(layoutTitle, 'Color', 'k');
[~, fileName] = fileparts(csvName);
exportgraphics(gcf, fullfile(plotFolder, ...
    [fileName '_without_theory.pdf']), 'ContentType', 'vector');
end

function [columnNames, values] = readMeasurementCsv(csvPath)
if ~isfile(csvPath)
    error('RCLReportPlots:MissingMeasurementCsv', ...
        'Could not find measurement data: %s', csvPath);
end
fileId = fopen(csvPath, 'r');
if fileId < 0
    error('RCLReportPlots:UnreadableMeasurementCsv', ...
        'Could not open measurement data: %s', csvPath);
end
fileCleanup = onCleanup(@() fclose(fileId));
headerLineNumber = 0;
headerLine = '';
while true
    line = fgetl(fileId);
    if ~ischar(line)
        break;
    end
    line = strtrim(line);
    if ~isempty(line) && ~startsWith(line, '#')
        headerLine = line;
        break;
    end
    headerLineNumber = headerLineNumber + 1;
end
clear fileCleanup;
if isempty(headerLine)
    error('RCLReportPlots:MissingMeasurementHeader', ...
        'Could not find a column header in "%s".', csvPath);
end

columnNames = strtrim(strsplit(headerLine, ','));
values = readmatrix(csvPath, 'NumHeaderLines', headerLineNumber);
if isempty(values) || size(values, 2) ~= numel(columnNames)
    error('RCLReportPlots:InvalidMeasurementCsv', ...
        'Unexpected number of data columns in "%s".', csvPath);
end
end

function plotMeasurementSeries(axesHandle, x, values, columns, columnNames)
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

function styleMeasurementAxes(axesHandle)
set(axesHandle, 'Color', 'w', 'XColor', 'k', 'YColor', 'k', ...
    'GridColor', [0.5 0.5 0.5]);
set([axesHandle.XLabel, axesHandle.YLabel, axesHandle.Title], ...
    'Color', 'k');
legendHandles = findobj(ancestor(axesHandle, 'figure'), 'Type', 'legend');
set(legendHandles, 'Color', 'w', 'TextColor', 'k', 'EdgeColor', 'k');
end
