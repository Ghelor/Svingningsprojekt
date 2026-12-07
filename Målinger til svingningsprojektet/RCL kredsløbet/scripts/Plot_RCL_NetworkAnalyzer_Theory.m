% Plot the R = 10 Ohm channel response and the R = 0 Ohm comparison.
scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);
dataFolder = fullfile(projectFolder, 'data');
plotFolder = fullfile(projectFolder, 'plots');
plotR10ChannelMagnitude(dataFolder, plotFolder);
plotNetworkResponse(dataFolder, plotFolder, ...
    '1muF4,7mH1ingenOhmmåling Måling af frekvens.csv', ...
    0, 'R = 0 Ohm');

function plotR10ChannelMagnitude(dataFolder, plotFolder)
data = readNetworkAnalyzerCsv(fullfile(dataFolder, ...
    '1muF4,7mH10Ohmmåling Måling af frekvens.csv'));
[frequency, channel1, channel2] = extractColumns(data);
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
[frequency, channel1, channel2, phaseMeasured] = extractColumns(data);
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
if width(data) < 4
    error('NetworkAnalyzerTheory:InvalidCsv', ...
        'Expected frequency, two magnitude columns, and phase in "%s".', csvPath);
end
end

function [frequency, channel1, channel2, phase] = extractColumns(data)
names = data.Properties.VariableNames;
frequencyColumn = find(contains(names, 'Frequency', 'IgnoreCase', true), 1);
channel1Column = find(contains(names, 'Channel 1 Magnitude', ...
    'IgnoreCase', true), 1);
channel2Column = find(contains(names, 'Channel 2 Magnitude', ...
    'IgnoreCase', true), 1);
phaseColumn = find(contains(data.Properties.VariableNames, ...
    'Phase', 'IgnoreCase', true), 1);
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
L = 4.7e-3;
C = 1e-6;
omega = 2*pi*frequency;
reactance = omega*L - 1./(omega*C);
impedanceMagnitude = sqrt(resistance.^2 + reactance.^2);
gain = 1./(omega*C.*impedanceMagnitude);
phaseTheory = -pi/2 - atan2(reactance, resistance);
phase = -phaseTheory*180/pi;
outputTheory = inputMagnitude.*gain;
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
