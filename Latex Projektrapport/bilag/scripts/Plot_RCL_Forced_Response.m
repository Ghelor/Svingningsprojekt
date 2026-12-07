% Compare the measured forced response with the RLC model for R = 10 and 1000 Ohm.
% The 10 Ohm data also includes the measured phase response.

scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);
dataFolder = fullfile(projectFolder, 'data');
plotFolder = fullfile(projectFolder, 'plots');

set(groot, 'defaultFigureColor', 'w', ...
    'defaultAxesColor', 'w', 'defaultAxesXColor', 'k', ...
    'defaultAxesYColor', 'k', 'defaultAxesGridColor', [0.5 0.5 0.5], ...
    'defaultLegendColor', 'w', 'defaultLegendTextColor', 'k', ...
    'defaultLegendEdgeColor', 'k', 'defaultTextColor', 'k');

plotForcedResponse(dataFolder, plotFolder, ...
    '1muF4,7mH10Ohmmåling Måling af frekvens.csv', ...
    10, true, '10_bode_magnitude_R10_channel_comparison.pdf');
plotForcedResponse(dataFolder, plotFolder, ...
    ['1muF4,7mH1000Ohmmåling nu med RCL i rækkefølge  ' ...
    'network med phase og vinkelfrekvens channel 2.csv'], ...
    1000, false, '15_bode_magnitude_R1000_channel_comparison.pdf');

function plotForcedResponse(dataFolder, plotFolder, csvName, resistance, ...
    plotPhase, outputName)
csvPath = fullfile(dataFolder, csvName);
if ~isfile(csvPath)
    error('ForcedResponse:MissingCsv', ...
        'Could not find network-analyzer data: %s', csvPath);
end

data = readtable(csvPath, 'FileType', 'text', ...
    'VariableNamingRule', 'preserve');
frequencyColumn = findColumn(data, 'Frequency');
channel1Column = findColumn(data, 'Channel 1 Magnitude');
channel2Column = findColumn(data, 'Channel 2 Magnitude');
phaseColumn = findColumn(data, 'Phase');

frequency = data{:, frequencyColumn};
channel1Magnitude = data{:, channel1Column};
channel2Magnitude = data{:, channel2Column};
if plotPhase && isempty(phaseColumn)
    error('ForcedResponse:MissingPhase', ...
        'No phase column was found in "%s".', csvPath);
end

if plotPhase
    phaseMeasured = data{:, phaseColumn};
    validRows = isfinite(frequency) & frequency > 0 & ...
        isfinite(channel1Magnitude) & channel1Magnitude > 0 & ...
        isfinite(channel2Magnitude) & channel2Magnitude > 0 & ...
        isfinite(phaseMeasured);
    phaseMeasured = phaseMeasured(validRows);
else
    validRows = isfinite(frequency) & frequency > 0 & ...
        isfinite(channel1Magnitude) & channel1Magnitude > 0 & ...
        isfinite(channel2Magnitude) & channel2Magnitude > 0;
end

frequency = frequency(validRows);
channel1Magnitude = channel1Magnitude(validRows);
channel2Magnitude = channel2Magnitude(validRows);
if isempty(frequency)
    error('ForcedResponse:NoValidData', ...
        'No valid measurements were found in "%s".', csvPath);
end

[frequency, sortOrder] = sort(frequency);
channel1Magnitude = channel1Magnitude(sortOrder);
channel2Magnitude = channel2Magnitude(sortOrder);
if plotPhase
    phaseMeasured = phaseMeasured(sortOrder);
end

inductance = 4.7e-3;
capacitance = 1e-6;
omega = 2*pi*frequency;
omega0 = 1/sqrt(inductance*capacitance);
naturalFrequency = omega0/(2*pi);
dampingRatio = resistance/(2*inductance*omega0);
reactance = omega*inductance - 1./(omega*capacitance);
impedanceMagnitude = sqrt(resistance^2 + reactance.^2);
theoreticalGain = 1./(omega*capacitance.*impedanceMagnitude);
theoreticalGainDb = 20*log10(theoreticalGain);
measuredGain = channel1Magnitude./channel2Magnitude;
measuredInverseGain = channel2Magnitude./channel1Magnitude;
measuredGainDb = 20*log10(measuredGain);
measuredInverseGainDb = 20*log10(measuredInverseGain);
[gainR2, gainNrmse] = fitStatistics(theoreticalGainDb, measuredGainDb);
[inverseR2, inverseNrmse] = ...
    fitStatistics(theoreticalGainDb, measuredInverseGainDb);

if naturalFrequency < frequency(1) || naturalFrequency > frequency(end)
    error('ForcedResponse:FrequencyOutsideData', ...
        'The measured frequency range in "%s" does not include f0.', csvPath);
end

theoreticalGainAtF0 = 1/(omega0*capacitance*resistance);
theoreticalGainAtF0Db = 20*log10(theoreticalGainAtF0);
measuredGainAtF0 = interp1(frequency, measuredGain, naturalFrequency, 'linear');
measuredInverseGainAtF0 = interp1( ...
    frequency, measuredInverseGain, naturalFrequency, 'linear');
gainErrorAtF0 = 100*abs(measuredGainAtF0 - theoreticalGainAtF0) / ...
    theoreticalGainAtF0;
inverseGainErrorAtF0 = 100*abs(measuredInverseGainAtF0 - theoreticalGainAtF0) / ...
    theoreticalGainAtF0;

figure('Color', 'w', 'Position', [100 100 1000 650]);
semilogx(frequency, measuredGainDb, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('Measured |V_1/V_2| (R^2 = %.3f, NRMSE = %.1f%%)', ...
        gainR2, gainNrmse));
hold on;
semilogx(frequency, measuredInverseGainDb, ...
    'Color', [0.85 0.4 0.05], 'LineStyle', ':', 'LineWidth', 1.6, ...
    'DisplayName', sprintf('Measured |V_2/V_1| (R^2 = %.3f, NRMSE = %.1f%%)', ...
        inverseR2, inverseNrmse));

semilogx(frequency, theoreticalGainDb, '--', ...
    'Color', [0.8 0.1 0.65], 'LineWidth', 2.2, ...
    'DisplayName', sprintf('RLC theory (R = %g Ohm)', resistance));
xline(naturalFrequency, 'k:', ...
    sprintf('f_0 = %.1f Hz', naturalFrequency), ...
    'LabelVerticalAlignment', 'middle');
grid on;
xlabel('Frequency [Hz]');
ylabel('Magnitude [dB]');
title(sprintf('Forced response: R = %g Ohm, L = 4.7 mH, C = 1 uF', ...
    resistance));
legend('Location', 'best');
set(gca, 'Color', 'w', 'XColor', 'k', 'YColor', 'k');
text(0.02, 0.03, {
    sprintf('zeta = %.3f', dampingRatio)
    sprintf('|H_C(f_0)| = %.4f V/V (%+.2f dB)', ...
        theoreticalGainAtF0, theoreticalGainAtF0Db)
    sprintf('V_1/V_2 at f_0 = %.4f (%.1f%% difference)', ...
        measuredGainAtF0, gainErrorAtF0)
    sprintf('V_2/V_1 at f_0 = %.4f (%.1f%% difference)', ...
        measuredInverseGainAtF0, inverseGainErrorAtF0)
    sprintf('Fit in dB: R^2 = %.3f, NRMSE = %.1f%%', gainR2, gainNrmse)
    }, 'Units', 'normalized', 'VerticalAlignment', 'bottom', ...
    'BackgroundColor', 'w', 'EdgeColor', [0.7 0.7 0.7], ...
    'Margin', 6, 'FontSize', 10);
exportgraphics(gcf, fullfile(plotFolder, outputName), ...
    'ContentType', 'vector');

fprintf(['R = %g Ohm: f0 = %.2f Hz, |H_C(f0)| = %.5f V/V, ' ...
    'V1/V2 R^2 = %.4f, NRMSE = %.2f%%, difference at f0 = %.2f%%; ' ...
    'V2/V1 R^2 = %.4f, NRMSE = %.2f%%, difference at f0 = %.2f%%\n'], ...
    resistance, naturalFrequency, theoreticalGainAtF0, ...
    gainR2, gainNrmse, gainErrorAtF0, ...
    inverseR2, inverseNrmse, inverseGainErrorAtF0);

if plotPhase
    theoreticalPhase = (-pi/2 - atan2(reactance, resistance))*180/pi;
    % The analyzer uses the opposite sign convention for this measurement.
    theoreticalPhase = -theoreticalPhase;
    [phaseR2, phaseNrmse] = fitStatistics(theoreticalPhase, phaseMeasured);

    figure('Color', 'w', 'Position', [100 100 1000 650]);
    semilogx(frequency, phaseMeasured, 'b-', 'LineWidth', 1.8, ...
        'DisplayName', sprintf('Measured phase (R^2 = %.3f, NRMSE = %.1f%%)', ...
            phaseR2, phaseNrmse));
    hold on;
    semilogx(frequency, theoreticalPhase, '--', ...
        'Color', [0.8 0.1 0.65], 'LineWidth', 2.2, ...
        'DisplayName', 'RLC theory (analyzer sign convention)');
    xline(naturalFrequency, 'k:', ...
        sprintf('f_0 = %.1f Hz', naturalFrequency), ...
        'LabelVerticalAlignment', 'middle');
    grid on;
    xlabel('Frequency [Hz]');
    ylabel('Phase [deg]');
    title('Forced-response phase: R = 10 Ohm, L = 4.7 mH, C = 1 uF');
    legend('Location', 'best');
    set(gca, 'Color', 'w', 'XColor', 'k', 'YColor', 'k');
    exportgraphics(gcf, fullfile(plotFolder, ...
        '11_phase_response_R10_with_theory.pdf'), 'ContentType', 'vector');
    fprintf('R = 10 Ohm phase fit: R^2 = %.4f, NRMSE = %.2f%%\n', ...
        phaseR2, phaseNrmse);
end
end

function column = findColumn(data, columnText)
column = find(contains(data.Properties.VariableNames, columnText, ...
    'IgnoreCase', true), 1);
if isempty(column) && ~strcmpi(columnText, 'Phase')
    error('ForcedResponse:MissingColumn', ...
        'Could not find "%s" in the measurement data.', columnText);
end
end

function [rSquared, normalizedRmse] = fitStatistics(theoretical, measured)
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
