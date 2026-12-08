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
relativeChannels = readRelativeChannels(csvPath);

frequency = data{:, frequencyColumn};
channel1Magnitude = data{:, channel1Column};
channel2Magnitude = data{:, channel2Column};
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
impedanceMagnitude = sqrt(resistance^2 + reactance.^2);
theoreticalGain = 1./(omega*capacitance.*impedanceMagnitude);
theoreticalVoltage = inputVoltage .* theoreticalGain;
[voltageR2, voltageNrmse] = fitStatistics(theoreticalVoltage, measuredVoltage);

if naturalFrequency < frequency(1) || naturalFrequency > frequency(end)
    error('ForcedResponse:FrequencyOutsideData', ...
        'The measured frequency range in "%s" does not include f0.', csvPath);
end

figure('Color', 'w');
semilogx(frequency, measuredVoltage, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', 'Measured V_{C,peak}');
hold on;
semilogx(frequency, theoreticalVoltage, 'k--', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('RLC theory (R^2 = %.3f, NRMSE = %.1f%%)', ...
        voltageR2, voltageNrmse));
xline(naturalFrequency, 'k:', ...
    sprintf('f_0 = %.1f Hz', naturalFrequency), ...
    'LabelVerticalAlignment', 'middle', 'HandleVisibility', 'off');
grid on;
xlabel('Frequency [Hz]');
ylabel('Capacitor voltage V_{C,peak} [V]');
title(sprintf('Forced response: R = %g Ohm, L = 4.7 mH, C = 1 uF', ...
    resistance));
legend('Location', 'best');
set(gca, 'Color', 'w', 'XColor', 'k', 'YColor', 'k');
exportgraphics(gcf, fullfile(plotFolder, outputName), ...
    'ContentType', 'vector');

fprintf(['%s: R = %g Ohm, f0 = %.2f Hz, measured range = %.4f-%.4f V_peak, ' ...
    'R^2 = %.4f, NRMSE = %.2f%%\n'], ...
    outputName, resistance, naturalFrequency, ...
    min(measuredVoltage), max(measuredVoltage), voltageR2, voltageNrmse);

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
        'LabelVerticalAlignment', 'middle', 'HandleVisibility', 'off');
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

function column = findColumn(data, columnText)
column = find(contains(data.Properties.VariableNames, columnText, ...
    'IgnoreCase', true), 1);
if isempty(column) && ~strcmpi(columnText, 'Phase')
    error('ForcedResponse:MissingColumn', ...
        'Could not find "%s" in the measurement data.', columnText);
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
