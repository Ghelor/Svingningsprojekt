function RCLMethod2Figures()
% Generate the figures referenced by Experiment 2 in the report.
% Run this function from any folder; paths are resolved relative to this file.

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
end

function generateTransientFigures(dataFolder, plotFolder)
generateTransientResponseFigures(dataFolder, plotFolder);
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
    'DisplayName', sprintf('RCL theory (R^2 = %.3f, NRMSE = %.1f%%)', ...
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
plotMeasuredR10FrequencyResponse(dataFolder, plotFolder, ...
    '1muF4,7mH10Ohmmåling Måling af frekvens.csv');
plotForcedResponse(dataFolder, plotFolder, ...
    '1muF4,7mH10Ohmmåling Måling af frekvens.csv', ...
    10, true, '10_bode_magnitude_R10_measured_resistance.pdf');
plotInductorResponse(dataFolder, plotFolder, ...
    ['1muF4,7mH1000Ohmmåling nu med RCL i rækkefølge  ' ...
    'network med phase og vinkelfrekvens channel 2.csv'], ...
    1000, '15_bode_magnitude_R1000_measured_resistance.pdf', ...
    '16_phase_response_R1000_measured_resistance.pdf');
end

function plotMeasuredR10FrequencyResponse(dataFolder, plotFolder, csvName, ...
    outputName)
if nargin < 4
    outputName = 'rcl_frequency_response_R10_measured.pdf';
end
csvPath = fullfile(dataFolder, csvName);
if ~isfile(csvPath)
    error('ForcedResponse:MissingCsv', ...
        'Could not find network-analyzer data: %s', csvPath);
end

data = readtable(csvPath, 'FileType', 'text', ...
    'VariableNamingRule', 'preserve');
[frequency, channel1, channel2] = extractNetworkColumns(data);
relativeChannels = readRelativeChannels(csvPath);
if isequal(relativeChannels, [false true])
    measuredVoltage = channel1;
elseif isequal(relativeChannels, [true false])
    measuredVoltage = channel1 .* channel2;
else
    error('ForcedResponse:UnexpectedRelativeChannels', ...
        'Expected exactly one relative channel in "%s".', csvPath);
end

validRows = isfinite(frequency) & frequency > 0 & ...
    isfinite(measuredVoltage) & measuredVoltage > 0;
frequency = frequency(validRows);
measuredVoltage = measuredVoltage(validRows);
if isempty(frequency)
    error('ForcedResponse:NoValidData', ...
        'No valid measurements were found in "%s".', csvPath);
end
[frequency, sortOrder] = sort(frequency);
measuredVoltage = measuredVoltage(sortOrder);

[~, peakIndex] = max(measuredVoltage);
peakFrequency = frequency(peakIndex);
resonanceFrequency = 1/(2*pi*sqrt(4.7e-3*1e-6));

magnitudeFigure = figure('Color', 'w', 'Units', 'pixels', ...
    'Position', [100 100 1000 760]);
axesHandle = axes;
semilogx(axesHandle, frequency, measuredVoltage, '-', ...
    'Color', [0.12 0.36 0.62], 'LineWidth', 1.8, ...
    'Marker', 'o', 'MarkerSize', 4, ...
    'DisplayName', 'Measured capacitor voltage');
hold(axesHandle, 'on');
xline(axesHandle, peakFrequency, 'k:', ...
    'HandleVisibility', 'off');
xline(axesHandle, resonanceFrequency, 'k--', ...
    'HandleVisibility', 'off');
text(axesHandle, peakFrequency, 2.48, ...
    sprintf('f_{peak} = %.2f Hz', peakFrequency), ...
    'HorizontalAlignment', 'left', 'VerticalAlignment', 'top', ...
    'Interpreter', 'tex', 'FontSize', 11, 'Color', [0.2 0.2 0.2]);
text(axesHandle, resonanceFrequency, 2.34, ...
    sprintf('f_n = %.2f Hz', resonanceFrequency), ...
    'HorizontalAlignment', 'right', 'VerticalAlignment', 'top', ...
    'Interpreter', 'tex', 'FontSize', 11, 'Color', [0.2 0.2 0.2]);
hold(axesHandle, 'off');
grid(axesHandle, 'on');
ylim(axesHandle, [0 2.55]);
xlabel(axesHandle, 'Frequency [Hz]');
ylabel(axesHandle, 'Capacitor voltage magnitude [V]');
title(axesHandle, 'Measured frequency response: R = 10 Ohm', ...
    'FontWeight', 'bold', 'Color', [0.15 0.15 0.15]);
legend(axesHandle, 'Location', 'northoutside', 'Color', 'w', ...
    'TextColor', [0.2 0.2 0.2], 'Box', 'off');
set(axesHandle, 'Color', 'w', 'XColor', [0.2 0.2 0.2], ...
    'YColor', [0.2 0.2 0.2], 'GridColor', [0.84 0.86 0.88], ...
    'FontSize', 12, 'LineWidth', 1, 'TickDir', 'out', 'Box', 'off');

exportgraphics(gcf, fullfile(plotFolder, outputName), ...
    'ContentType', 'vector');
fprintf(['%s: measured peak = ' ...
    '%.2f Hz, resonance = %.2f Hz\n'], ...
    outputName, peakFrequency, resonanceFrequency);
end

function plotForcedResponse(dataFolder, plotFolder, csvName, resistance, ...
    plotPhase, outputName)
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
if naturalFrequency < frequency(1) || naturalFrequency > frequency(end)
    error('ForcedResponse:FrequencyOutsideData', ...
        'The measured frequency range in "%s" does not include f_n.', csvPath);
end
peakFrequency = 1/(2*pi)*sqrt( ...
    1/(inductance*capacitance)-resistance^2/(2*inductance^2));

magnitudeFigure = figure('Color', 'w', 'Units', 'pixels', ...
    'Position', [100 100 1000 760]);
layout = tiledlayout(5, 1, 'TileSpacing', 'compact', 'Padding', 'compact');
responseAxes = nexttile(layout, 1, [4 1]);
semilogx(responseAxes, frequency, measuredVoltage, '-', ...
    'Color', [0.12 0.36 0.62], 'LineWidth', 1.8, ...
    'DisplayName', 'Measured capacitor voltage');
hold(responseAxes, 'on');
semilogx(responseAxes, frequency, theoreticalVoltage, '--', ...
    'Color', [0.85 0.35 0.16], 'LineWidth', 1.8, ...
    'DisplayName', sprintf( ...
    'Analytical particular solution (R = %g Ohm, R^2 = %.3f, NRMSE = %.1f%%)', ...
    resistance, voltageR2, voltageNrmse));
xline(responseAxes, naturalFrequency, 'k:', ...
    sprintf('f_n = %.1f Hz', naturalFrequency), ...
    'LabelVerticalAlignment', 'middle', 'HandleVisibility', 'off');
xline(responseAxes, peakFrequency, 'k--', ...
    sprintf('f_{peak} = %.1f Hz', peakFrequency), ...
    'LabelVerticalAlignment', 'middle', 'HandleVisibility', 'off');
grid(responseAxes, 'on');
xlabel(responseAxes, 'Frequency [Hz]');
ylabel(responseAxes, 'Capacitor voltage magnitude [V]');
title(responseAxes, ...
    'Forced response: measured data and analytical particular solution', ...
    'FontWeight', 'bold', 'Color', [0.15 0.15 0.15]);
legend(responseAxes, 'Orientation', 'horizontal', ...
    'Location', 'northoutside', 'Color', 'w', ...
    'TextColor', [0.2 0.2 0.2], 'Box', 'off');
set(responseAxes, 'Color', 'w', 'XColor', [0.2 0.2 0.2], ...
    'YColor', [0.2 0.2 0.2], 'GridColor', [0.84 0.86 0.88], ...
    'FontSize', 12, 'LineWidth', 1, 'TickDir', 'out', 'Box', 'off');

detailsAxes = nexttile(layout);
axis(detailsAxes, 'off');
text(detailsAxes, 0.01, 0.95, {
    '$Z_0(\omega)=\frac{f_0}{\omega_0^2-\omega^2+2i\zeta\omega_0\omega}$'
    '$z_{\mathrm p}(t,\omega)=|Z_0(\omega)|\cos(\omega t+\arg Z_0(\omega))$'
    sprintf('$R=%g\\,\\Omega,\\quad L=4.7\\,\\mathrm{mH},\\quad C=1\\,\\mu\\mathrm{F}$', ...
        resistance)
    sprintf('$f_0=V_0/(LC),\\quad R^2=%.3f,\\quad \\mathrm{NRMSE}=%.2f\\%%$', ...
        voltageR2, voltageNrmse)
    }, 'Units', 'normalized', 'VerticalAlignment', 'top', ...
    'Interpreter', 'latex', 'FontSize', 12, ...
    'Color', [0.2 0.2 0.2]);
exportgraphics(magnitudeFigure, fullfile(plotFolder, outputName), ...
    'ContentType', 'vector');
fprintf(['%s: R = %g Ohm, f_n = %.2f Hz, measured range = %.4f-%.4f V, ' ...
    'R^2 = %.4f, NRMSE = %.2f%%\n'], ...
    outputName, resistance, naturalFrequency, ...
    min(measuredVoltage), max(measuredVoltage), voltageR2, voltageNrmse);

if plotPhase
    theoreticalPhase = (-pi/2 - atan2(reactance, resistance))*180/pi;
    theoreticalPhase = -theoreticalPhase;
    [phaseR2, phaseNrmse] = fitStatistics(theoreticalPhase, phaseMeasured);

    phaseFigure = figure('Color', 'w', 'Units', 'pixels', ...
        'Position', [100 100 1000 760]);
    phaseLayout = tiledlayout(5, 1, 'TileSpacing', 'compact', ...
        'Padding', 'compact');
    phaseAxes = nexttile(phaseLayout, 1, [4 1]);
    semilogx(phaseAxes, frequency, phaseMeasured, '-', ...
        'Color', [0.12 0.36 0.62], 'LineWidth', 1.8, ...
        'DisplayName', 'Measured phase');
    hold(phaseAxes, 'on');
    semilogx(phaseAxes, frequency, theoreticalPhase, '--', ...
        'Color', [0.85 0.35 0.16], 'LineWidth', 1.8, ...
        'DisplayName', sprintf( ...
        'Analytical particular solution (R = %g Ohm, NRMSE = %.1f%%)', ...
        resistance, phaseNrmse));
    xline(phaseAxes, naturalFrequency, 'k:', ...
            sprintf('f_n = %.1f Hz', naturalFrequency), ...
        'LabelVerticalAlignment', 'middle', 'HandleVisibility', 'off');
    xline(phaseAxes, peakFrequency, 'k--', ...
        sprintf('f_{peak} = %.1f Hz', peakFrequency), ...
        'LabelVerticalAlignment', 'middle', 'HandleVisibility', 'off');
    grid(phaseAxes, 'on');
    xlabel(phaseAxes, 'Frequency [Hz]');
    ylabel(phaseAxes, 'Phase [deg]');
    title(phaseAxes, ...
        'Forced-response phase: measured data and analytical particular solution', ...
        'FontWeight', 'bold', 'Color', [0.15 0.15 0.15]);
    legend(phaseAxes, 'Orientation', 'horizontal', ...
        'Location', 'northoutside', 'Color', 'w', ...
        'TextColor', [0.2 0.2 0.2], 'Box', 'off');
    set(phaseAxes, 'Color', 'w', 'XColor', [0.2 0.2 0.2], ...
        'YColor', [0.2 0.2 0.2], 'GridColor', [0.84 0.86 0.88], ...
        'FontSize', 12, 'LineWidth', 1, 'TickDir', 'out', 'Box', 'off');

    phaseDetailsAxes = nexttile(phaseLayout);
    axis(phaseDetailsAxes, 'off');
    text(phaseDetailsAxes, 0.01, 0.95, {
        '$Z_0(\omega)=\frac{f_0}{\omega_0^2-\omega^2+2i\zeta\omega_0\omega}$'
        '$z_{\mathrm p}(t,\omega)=|Z_0(\omega)|\cos(\omega t+\arg Z_0(\omega))$'
        sprintf('$R=%g\\,\\Omega,\\quad L=4.7\\,\\mathrm{mH},\\quad C=1\\,\\mu\\mathrm{F}$', ...
            resistance)
        sprintf('$f_0=V_0/(LC),\\quad R^2=%.3f,\\quad \\mathrm{NRMSE}=%.2f\\%%$', ...
            phaseR2, phaseNrmse)
        }, 'Units', 'normalized', 'VerticalAlignment', 'top', ...
        'Interpreter', 'latex', 'FontSize', 12, ...
        'Color', [0.2 0.2 0.2]);
    exportgraphics(gcf, fullfile(plotFolder, ...
        '11_phase_response_R10_measured_resistance.pdf'), ...
        'ContentType', 'vector');
    fprintf(['11_phase_response_R10_measured_resistance.pdf: R^2 = %.4f, ' ...
        'NRMSE = %.2f%%\n'], phaseR2, phaseNrmse);
end
end

function plotInductorResponse(dataFolder, plotFolder, csvName, ...
    measuredResistance, outputName, phaseOutputName)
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
[modelMagnitude, modelPhase] = inductorOutputResponse( ...
    omega, measuredResistance, inductance, capacitance);
[nominalMagnitudeR2, nominalMagnitudeNrmse] = ...
    fitStatistics(modelMagnitude, measuredMagnitude);
effectiveResistance = fminbnd(@(resistance) magnitudeFitError( ...
    resistance, omega, measuredMagnitude, inductance, capacitance), 1, 1000);
[fitMagnitude, fitPhase] = inductorOutputResponse( ...
    omega, effectiveResistance, inductance, capacitance);
[fitMagnitudeR2, fitMagnitudeNrmse] = ...
    fitStatistics(fitMagnitude, measuredMagnitude);
nominalPhaseResidual = wrapPhase(measuredPhase - modelPhase);
fitPhaseResidual = wrapPhase(measuredPhase - fitPhase);
nominalPhaseRmse = sqrt(mean(nominalPhaseResidual.^2));
fitPhaseRmse = sqrt(mean(fitPhaseResidual.^2));
smoothFrequency = logspace(log10(min(frequency)), ...
    log10(max(frequency)), 500);
[nominalSmoothMagnitude, nominalSmoothPhase] = inductorOutputResponse( ...
    2*pi*smoothFrequency, measuredResistance, inductance, capacitance);
[fitSmoothMagnitude, fitSmoothPhase] = inductorOutputResponse( ...
    2*pi*smoothFrequency, effectiveResistance, inductance, capacitance);

magnitudeFigure = figure('Color', 'w', 'Units', 'pixels', ...
    'Position', [100 100 1000 760]);
magnitudeLayout = tiledlayout(5, 1, 'TileSpacing', 'compact', ...
    'Padding', 'compact');
magnitudeAxes = nexttile(magnitudeLayout, 1, [4 1]);
semilogx(magnitudeAxes, frequency, measuredMagnitude, 'o', ...
    'Color', [0.12 0.36 0.62], 'MarkerSize', 4, ...
    'DisplayName', 'Measured transfer magnitude');
hold(magnitudeAxes, 'on');
semilogx(magnitudeAxes, smoothFrequency, nominalSmoothMagnitude, '--', ...
    'Color', [0.45 0.45 0.45], 'LineWidth', 1.6, ...
    'DisplayName', sprintf('Nominal model (R = %g Ohm)', measuredResistance));
semilogx(magnitudeAxes, smoothFrequency, fitSmoothMagnitude, '-', ...
    'Color', [0.15 0.55 0.28], 'LineWidth', 1.8, ...
    'DisplayName', sprintf( ...
    'Effective-resistance fit (R = %.1f Ohm, R^2 = %.3f, NRMSE = %.2f%%)', ...
    effectiveResistance, fitMagnitudeR2, fitMagnitudeNrmse));
xline(magnitudeAxes, 1/(2*pi*sqrt(inductance*capacitance)), 'k:', 'f_n', ...
    'LabelVerticalAlignment', 'middle', 'HandleVisibility', 'off');
grid(magnitudeAxes, 'on');
xlabel(magnitudeAxes, 'Frequency [Hz]');
ylabel(magnitudeAxes, 'Transfer magnitude [V/V]');
title(magnitudeAxes, ...
    'Inductor-output response: measured data and RLC model comparison', ...
    'FontWeight', 'bold', 'Color', [0.15 0.15 0.15]);
legend(magnitudeAxes, 'Orientation', 'horizontal', ...
    'Location', 'northoutside', 'Color', 'w', ...
    'TextColor', [0.2 0.2 0.2], 'Box', 'off');
set(magnitudeAxes, 'Color', 'w', 'XColor', [0.2 0.2 0.2], ...
    'YColor', [0.2 0.2 0.2], 'GridColor', [0.84 0.86 0.88], ...
    'FontSize', 12, 'LineWidth', 1, 'TickDir', 'out', 'Box', 'off');

magnitudeDetailsAxes = nexttile(magnitudeLayout);
axis(magnitudeDetailsAxes, 'off');
text(magnitudeDetailsAxes, 0.01, 0.95, {
    '$H_L(j\omega)=\frac{j\omega L}{R+j\omega L+(j\omega C)^{-1}}$'
    sprintf('$R_{\\mathrm{nominal}}=%g\\,\\Omega$', measuredResistance)
    sprintf(['$R_{\\mathrm{fit}}=%.1f\\,\\Omega,\\quad ' ...
        'R^2=%.3f,\\quad \\mathrm{NRMSE}=%.2f\\%%$'], ...
        effectiveResistance, fitMagnitudeR2, fitMagnitudeNrmse)
    sprintf('$\\mathrm{NRMSE}_{\\mathrm{nominal}}=%.2f\\%%$', ...
        nominalMagnitudeNrmse)
    }, 'Units', 'normalized', 'VerticalAlignment', 'top', ...
    'Interpreter', 'latex', 'FontSize', 12, ...
    'Color', [0.2 0.2 0.2]);
exportgraphics(magnitudeFigure, fullfile(plotFolder, outputName), ...
    'ContentType', 'vector');

phaseFigure = figure('Color', 'w', 'Units', 'pixels', ...
    'Position', [100 100 1000 760]);
phaseLayout = tiledlayout(5, 1, 'TileSpacing', 'compact', ...
    'Padding', 'compact');
phaseAxes = nexttile(phaseLayout, 1, [4 1]);
semilogx(phaseAxes, frequency, measuredPhase, 'o', ...
    'Color', [0.12 0.36 0.62], 'MarkerSize', 4, ...
    'DisplayName', 'Measured phase');
hold(phaseAxes, 'on');
semilogx(phaseAxes, smoothFrequency, nominalSmoothPhase, '--', ...
    'Color', [0.45 0.45 0.45], 'LineWidth', 1.6, ...
    'DisplayName', sprintf('Nominal model (R = %g Ohm)', measuredResistance));
semilogx(phaseAxes, smoothFrequency, fitSmoothPhase, '-', ...
    'Color', [0.15 0.55 0.28], 'LineWidth', 1.8, ...
    'DisplayName', sprintf( ...
    'Effective-resistance fit (R = %.1f Ohm, RMSE = %.2f deg)', ...
    effectiveResistance, fitPhaseRmse));
xline(phaseAxes, 1/(2*pi*sqrt(inductance*capacitance)), 'k:', 'f_n', ...
    'LabelVerticalAlignment', 'middle', 'HandleVisibility', 'off');
grid(phaseAxes, 'on');
xlabel(phaseAxes, 'Frequency [Hz]');
ylabel(phaseAxes, 'Phase [deg]');
title(phaseAxes, ...
    'Inductor-output phase: measured data and RLC model comparison', ...
    'FontWeight', 'bold', 'Color', [0.15 0.15 0.15]);
legend(phaseAxes, 'Orientation', 'horizontal', ...
    'Location', 'northoutside', 'Color', 'w', ...
    'TextColor', [0.2 0.2 0.2], 'Box', 'off');
set(phaseAxes, 'Color', 'w', 'XColor', [0.2 0.2 0.2], ...
    'YColor', [0.2 0.2 0.2], 'GridColor', [0.84 0.86 0.88], ...
    'FontSize', 12, 'LineWidth', 1, 'TickDir', 'out', 'Box', 'off');

phaseDetailsAxes = nexttile(phaseLayout);
axis(phaseDetailsAxes, 'off');
text(phaseDetailsAxes, 0.01, 0.95, {
    '$H_L(j\omega)=\frac{j\omega L}{R+j\omega L+(j\omega C)^{-1}}$'
    sprintf('$R_{\\mathrm{nominal}}=%g\\,\\Omega$', measuredResistance)
    sprintf('$R_{\\mathrm{fit}}=%.1f\\,\\Omega$', effectiveResistance)
    sprintf('$\\mathrm{RMSE}_{\\mathrm{nominal}}=%.2f^\\circ$', ...
        nominalPhaseRmse)
    sprintf('$\\mathrm{RMSE}_{\\mathrm{fit}}=%.2f^\\circ$', fitPhaseRmse)
    }, 'Units', 'normalized', 'VerticalAlignment', 'top', ...
    'Interpreter', 'latex', 'FontSize', 12, ...
    'Color', [0.2 0.2 0.2]);
exportgraphics(phaseFigure, fullfile(plotFolder, phaseOutputName), ...
    'ContentType', 'vector');
fprintf(['%s: nominal R = %g Ohm (R^2 = %.4f, NRMSE = %.2f%%); ' ...
    'fitted R = %.2f Ohm (R^2 = %.4f, NRMSE = %.2f%%, ' ...
    'phase RMSE = %.2f deg; nominal phase RMSE = %.2f deg)\n'], ...
    outputName, measuredResistance, nominalMagnitudeR2, ...
    nominalMagnitudeNrmse, effectiveResistance, fitMagnitudeR2, ...
    fitMagnitudeNrmse, fitPhaseRmse, nominalPhaseRmse);
end

function [magnitude, phase] = inductorOutputResponse( ...
    omega, resistance, inductance, capacitance)
denominatorReal = 1 - omega.^2*inductance*capacitance;
denominatorImaginary = omega*resistance*capacitance;
magnitude = omega.^2*inductance*capacitance ./ ...
    hypot(denominatorReal, denominatorImaginary);
phase = atan2(denominatorImaginary, -denominatorReal)*180/pi;
end

function error = magnitudeFitError( ...
    resistance, omega, measuredMagnitude, inductance, capacitance)
modelMagnitude = inductorOutputResponse( ...
    omega, resistance, inductance, capacitance);
residualsDb = 20*log10(measuredMagnitude) - 20*log10(modelMagnitude);
error = sum(residualsDb.^2);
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
    'rcl_sweep_10kHz_R10_measured.pdf'
    };
for csvIndex = 1:numel(sweepCsvNames)
    if csvIndex == numel(sweepCsvNames)
        plotMeasuredSweep(dataFolder, plotFolder, ...
            sweepCsvNames{csvIndex}, sweepOutputNames{csvIndex});
    else
        plotRawMeasurement(dataFolder, plotFolder, ...
            sweepCsvNames{csvIndex}, sweepOutputNames{csvIndex});
    end
end

plotMeasuredSweepSignals(dataFolder, plotFolder, ...
    ['1muF4,7mH10Ohmmåling nu med RCL i rækkefølge  ' ...
    'sweep op til 5 Khz den anden var 2.5.csv']);
plotNetworkAnalyzerMeasurement(dataFolder, plotFolder, ...
    ['1muF4,7mH1000Ohmmåling nu med RCL i rækkefølge  ' ...
    'network med phase og vinkelfrekvens.csv']);
end

function plotMeasuredSweep(dataFolder, plotFolder, csvName, outputName)
csvPath = fullfile(dataFolder, csvName);
[columnNames, values] = readMeasurementCsv(csvPath);
if size(values, 2) ~= numel(columnNames) || size(values, 2) < 3
    error('RCLReportPlots:InvalidMeasurementCsv', ...
        'Expected a time column and at least two channels in "%s".', csvPath);
end

[~, fileName] = fileparts(csvName);
time = values(:, 1);
capacitorVoltage = values(:, 2);
inputVoltage = values(:, 3);
inductance = 4.7e-3;
capacitance = 1e-6;
resistance = 10;
omega0 = 1/sqrt(inductance*capacitance);
naturalFrequency = omega0/(2*pi);
dampingRatio = resistance/(2*inductance*omega0);

firstSweepRows = time < 0;
if ~any(firstSweepRows)
    error('RCLReportPlots:MissingSweepInterval', ...
        'No pre-resonance sweep samples were found in "%s".', csvPath);
end
[~, peakRow] = max(abs(capacitorVoltage(firstSweepRows)));
firstSweepIndices = find(firstSweepRows);
peakTime = time(firstSweepIndices(peakRow));
peakFrequency = measuredSweepFrequency(time, inputVoltage, peakTime);

figure('Name', fileName, 'NumberTitle', 'off', 'Color', 'w', ...
    'Units', 'pixels', 'Position', [100 100 1000 760]);
layout = tiledlayout(5, 1, 'TileSpacing', 'compact', 'Padding', 'compact');
axesHandle = nexttile(layout, 1, [4 1]);
plot(axesHandle, time, inputVoltage, '-', ...
    'Color', [0.50 0.53 0.57], 'LineWidth', 0.9, ...
    'DisplayName', 'Measured input (Channel 2)');
hold(axesHandle, 'on');
plot(axesHandle, time, capacitorVoltage, '-', ...
    'Color', [0.12 0.36 0.62], 'LineWidth', 1.8, ...
    'DisplayName', 'Measured capacitor voltage (Channel 1)');
xline(axesHandle, peakTime, 'k:', ...
    sprintf('f_{peak} = %.2f Hz', peakFrequency), ...
    'LabelVerticalAlignment', 'middle', 'HandleVisibility', 'off');
hold(axesHandle, 'off');
grid(axesHandle, 'on');
set(axesHandle, 'Color', 'w', 'XColor', [0.2 0.2 0.2], ...
    'YColor', [0.2 0.2 0.2], 'GridColor', [0.84 0.86 0.88], ...
    'FontSize', 12, 'LineWidth', 1, 'TickDir', 'out', 'Box', 'off');
xlabel(axesHandle, columnNames{1}, 'Interpreter', 'none');
ylabel(axesHandle, 'Voltage (V)');
title(axesHandle, 'Measured R = 10 Ohm frequency sweep', ...
    'FontWeight', 'bold', 'Color', [0.15 0.15 0.15]);
legend(axesHandle, 'Orientation', 'horizontal', ...
    'Location', 'northoutside', 'Color', 'w', ...
    'TextColor', [0.2 0.2 0.2], 'Box', 'off');
xlim(axesHandle, [min(time) max(time)]);

detailsAxes = nexttile(layout);
axis(detailsAxes, 'off');
text(detailsAxes, 0.01, 0.95, {
    '$LC\ddot V_C+RC\dot V_C+V_C=V_{\mathrm{in}}(t)$'
    '$Z_0 = \frac{f_0}{\sqrt{\omega_0^2-\omega^2+2\zeta j\omega\omega_0}}$'
    sprintf(['$\\omega_0=%.2f\\,\\mathrm{rad/s},\\quad ' ...
        'f_n=%.2f\\,\\mathrm{Hz},\\quad \\zeta=%.5f$'], ...
        omega0, naturalFrequency, dampingRatio)
    '$f_0$: forcing amplitude'
    }, 'Units', 'normalized', 'VerticalAlignment', 'top', ...
    'Interpreter', 'latex', 'FontSize', 12, 'Color', [0.2 0.2 0.2]);

exportgraphics(gcf, fullfile(plotFolder, outputName), ...
    'ContentType', 'vector');
fprintf('%s: measured sweep, f_peak = %.2f Hz, f_n = %.2f Hz\n', ...
    fileName, peakFrequency, naturalFrequency);
end

function frequency = measuredSweepFrequency(time, inputVoltage, sampleTime)
crossingIndices = find(diff(sign(inputVoltage)) ~= 0);
if numel(crossingIndices) < 4
    error('RCLReportPlots:InsufficientSweepCrossings', ...
        'Could not estimate the sweep frequency from the input waveform.');
end
crossingTimes = time(crossingIndices) - inputVoltage(crossingIndices) .* ...
    (time(crossingIndices+1)-time(crossingIndices)) ./ ...
    (inputVoltage(crossingIndices+1)-inputVoltage(crossingIndices));
cycleCrossings = crossingTimes(1:2:end);
cycleMidTimes = (cycleCrossings(1:end-1)+cycleCrossings(2:end))/2;
cycleFrequencies = 1./diff(cycleCrossings);
frequency = interp1(cycleMidTimes, cycleFrequencies, sampleTime, ...
    'linear', 'extrap');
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
[fittedVoltage, fittedResistance, fittedGain, fittedR2, fittedNrmse] = ...
    fitSweepCapacitorResponse(time, values(:, 3), values(:, 2), ...
    4.7e-3, 1e-6);
[nominalR2, nominalNrmse] = fitStatistics( ...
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
    'DisplayName', sprintf( ...
    'Nominal theory (R = 10 Ohm, R^2 = %.3f, NRMSE = %.2f%%)', ...
    nominalR2, nominalNrmse));
plot(axesHandle, time, fittedVoltage, '-', ...
    'Color', [0.15 0.55 0.28], 'LineWidth', 1.8, ...
    'DisplayName', sprintf( ...
    'Fitted model (R = %.1f Ohm, R^2 = %.3f, NRMSE = %.2f%%)', ...
    fittedResistance, fittedR2, fittedNrmse));
if strcmp(outputName, 'rcl_sweep_10kHz_R10_with_theory.pdf')
    peakFrequency = 1/(2*pi)*sqrt( ...
        1/(4.7e-3*1e-6)-10^2/(2*(4.7e-3)^2));
    firstSweepRows = time < 0;
    [~, peakRow] = max(abs(values(firstSweepRows, 2)));
    firstSweepIndices = find(firstSweepRows);
    peakTime = time(firstSweepIndices(peakRow));
    xline(axesHandle, peakTime, 'k:', ...
        sprintf('f_{peak} = %.2f Hz', peakFrequency), ...
        'LabelVerticalAlignment', 'middle', 'HandleVisibility', 'off');
end
hold(axesHandle, 'off');
grid(axesHandle, 'on');
set(axesHandle, 'Color', 'w', 'XColor', [0.2 0.2 0.2], ...
    'YColor', [0.2 0.2 0.2], 'GridColor', [0.84 0.86 0.88], ...
    'FontSize', 12, 'LineWidth', 1, 'TickDir', 'out', 'Box', 'off');
xlabel(axesHandle, columnNames{1}, 'Interpreter', 'none');
ylabel(axesHandle, 'Voltage (V)');
title(axesHandle, ...
    'R = 10 Ohm: measured sweep, nominal theory, and fitted model', ...
    'FontWeight', 'bold', 'Color', [0.15 0.15 0.15]);
legend(axesHandle, 'Orientation', 'horizontal', ...
    'Location', 'northoutside', 'Color', 'w', ...
    'TextColor', [0.2 0.2 0.2], 'Box', 'off');
xlim(axesHandle, [min(time) max(time)]);

detailsAxes = nexttile(layout);
axis(detailsAxes, 'off');
if false
    '$LC\\ddot V_C+RC\\dot V_C+V_C=V_{\\mathrm{in}}$'
    sprintf(['$R_{\mathrm{nom}}=10\\,\\Omega,\\quad ' ...
    'R_{\mathrm{fit}}=%.1f\\,\\Omega$'], fittedResistance)
    sprintf(['$R^2_{\mathrm{nom}}=%.3f,\\quad ' ...
    '\\mathrm{NRMSE}_{\\mathrm{nom}}=%.2f\\%%$'], ...
    nominalR2, nominalNrmse)
    sprintf(['$R^2_{\mathrm{fit}}=%.3f,\\quad ' ...
    '\\mathrm{NRMSE}_{\\mathrm{fit}}=%.2f\\%%$'], ...
    fittedR2, fittedNrmse)
end
text(detailsAxes, 0.01, 0.95, {
    'LC d^2V_C/dt^2 + RC dV_C/dt + V_C = V_in(t)'
    sprintf('Nominal R = 10 Ohm; fitted R = %.1f Ohm', ...
        fittedResistance)
    sprintf('Nominal: R^2 = %.3f; NRMSE = %.2f%%', ...
        nominalR2, nominalNrmse)
    sprintf('Fitted: R^2 = %.3f; NRMSE = %.2f%%', ...
        fittedR2, fittedNrmse)
    }, 'Units', 'normalized', 'VerticalAlignment', 'top', ...
    'FontSize', 12, 'Color', [0.2 0.2 0.2]);

exportgraphics(gcf, fullfile(plotFolder, ...
    outputName), 'ContentType', 'vector');
fprintf(['%s: nominal R^2 = %.5f, nominal NRMSE = %.2f%%; ' ...
    'fitted R = %.2f Ohm, fitted R^2 = %.5f, ' ...
    'fitted NRMSE = %.2f%%\n'], ...
    fileName, nominalR2, nominalNrmse, fittedResistance, ...
    fittedR2, fittedNrmse);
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

function [fittedVoltage, fittedResistance, fittedGain, rSquared, ...
    normalizedRmse] = ...
    fitSweepCapacitorResponse(time, inputVoltage, measuredOutput, ...
    inductance, capacitance)
objective = @(candidateResistance) ...
    sweepResponseObjective(time, inputVoltage, measuredOutput, ...
    candidateResistance, inductance, capacitance);
fittedResistance = fminbnd(objective, 5, 50, ...
    optimset('TolX', 0.1));
fittedVoltage = simulateSweepCapacitorResponse( ...
    time, inputVoltage, measuredOutput, fittedResistance, ...
    inductance, capacitance);
fittedGain = 1;
[rSquared, normalizedRmse] = fitStatistics( ...
    fittedVoltage, measuredOutput);
end

function objective = sweepResponseObjective(time, inputVoltage, ...
    measuredOutput, resistance, inductance, capacitance)
candidateVoltage = simulateSweepCapacitorResponse( ...
    time, inputVoltage, measuredOutput, resistance, inductance, capacitance);
objective = sum((measuredOutput - candidateVoltage).^2);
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
