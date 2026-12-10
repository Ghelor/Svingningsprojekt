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
    10, true, '10_bode_magnitude_R10_channel_comparison.pdf', false, ...
    '11_phase_response_R10_with_theory.pdf');
plotInductorResponseFit(dataFolder, plotFolder, ...
    ['1muF4,7mH1000Ohmmåling nu med RCL i rækkefølge  ' ...
    'network med phase og vinkelfrekvens channel 2.csv'], ...
    1000, '15_bode_magnitude_R1000_channel_comparison.pdf', ...
    '16_phase_response_R1000_channel_comparison.pdf');

function plotForcedResponse(dataFolder, plotFolder, csvName, resistance, ...
    plotPhase, outputName, compareResistance, phaseOutputName)
csvPath = fullfile(dataFolder, csvName);
if ~isfile(csvPath)
    error('ForcedResponse:MissingCsv', ...
        'Could not find network-analyzer data: %s', csvPath);
end

data = readtable(csvPath, 'FileType', 'text', ...
    'VariableNamingRule', 'preserve');
frequencyColumn = findColumn(data, 'Frequency');
channel1Column = findColumn(data, 'Channel 1 Magnitude (V)');
channel2Column = findColumn(data, 'Channel 2 Magnitude (V)');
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
xline(naturalFrequency, 'k:', ...
    sprintf('f_0 = %.1f Hz', naturalFrequency), ...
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
    theoreticalPhaseForResistance = @(candidateResistance) ...
        (pi/2 + atan2(reactance, candidateResistance))*180/pi;
    theoreticalPhase = theoreticalPhaseForResistance(resistance);
    [phaseR2, phaseNrmse] = fitStatistics(theoreticalPhase, phaseMeasured);
    if compareResistance
        comparisonPhase = ...
            theoreticalPhaseForResistance(comparisonResistance);
        [comparisonPhaseR2, comparisonPhaseNrmse] = ...
            fitStatistics(comparisonPhase, phaseMeasured);
    end

    figure('Color', 'w', 'Position', [100 100 1000 650]);
    semilogx(frequency, phaseMeasured, 'b-', 'LineWidth', 1.8, ...
        'DisplayName', 'Measured phase');
    hold on;
    semilogx(frequency, theoreticalPhase, '--', ...
        'Color', [0.8 0.1 0.65], 'LineWidth', 2.2, ...
        'DisplayName', sprintf( ...
        'Theory, R = %g Ohm (R^2 = %.3f, NRMSE = %.1f%%)', ...
        resistance, phaseR2, phaseNrmse));
    if compareResistance
        semilogx(frequency, comparisonPhase, '--', ...
            'Color', [0.85 0.33 0.1], 'LineWidth', 2.2, ...
            'DisplayName', sprintf( ...
            'Selected model, R = %g Ohm (R^2 = %.3f, NRMSE = %.1f%%)', ...
            comparisonResistance, comparisonPhaseR2, comparisonPhaseNrmse));
    end
    xline(naturalFrequency, 'k:', ...
        sprintf('f_0 = %.1f Hz', naturalFrequency), ...
        'LabelVerticalAlignment', 'middle', 'HandleVisibility', 'off');
    grid on;
    xlabel('Frequency [Hz]');
    ylabel('Phase [deg]');
    if compareResistance
        title(sprintf(['Forced-response phase: nominal R = %g Ohm, ' ...
            'selected model R = %g Ohm, L = 4.7 mH, C = 1 uF'], ...
            resistance, comparisonResistance));
    else
        title(sprintf( ...
            'Forced-response phase: R = %g Ohm, L = 4.7 mH, C = 1 uF', ...
            resistance));
    end
    legend('Location', 'best');
    set(gca, 'Color', 'w', 'XColor', 'k', 'YColor', 'k');
    exportgraphics(gcf, fullfile(plotFolder, phaseOutputName), ...
        'ContentType', 'vector');
    fprintf('R = %g Ohm phase fit: R^2 = %.4f, NRMSE = %.2f%%\n', ...
        resistance, phaseR2, phaseNrmse);
    if compareResistance
        fprintf(['Selected comparison R = %g Ohm phase fit: ' ...
            'R^2 = %.4f, NRMSE = %.2f%%\n'], ...
            comparisonResistance, comparisonPhaseR2, comparisonPhaseNrmse);
    end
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
frequencyColumn = findColumn(data, 'Frequency');
magnitudeColumn = findColumn(data, 'Channel 1 Magnitude (V)');
phaseColumn = findColumn(data, 'Phase');
relativeChannels = readRelativeChannels(csvPath);
if ~isequal(relativeChannels, [true false])
    error('ForcedResponse:UnexpectedRelativeChannels', ...
        'Expected Channel 1 to be relative and Channel 2 absolute in "%s".', ...
        csvPath);
end
if isempty(phaseColumn)
    error('ForcedResponse:MissingPhase', ...
        'No phase column was found in "%s".', csvPath);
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
    [candidateMagnitude, candidatePhase] = inductorResponse( ...
        omega, candidateResistance, inductance, capacitance);
    candidateGain = sum(measuredMagnitude.*candidateMagnitude) / ...
        sum(candidateMagnitude.^2);
    phaseDifference = wrapPhase(measuredPhase - candidatePhase);
    candidatePhaseOffset = atan2d( ...
        mean(sind(phaseDifference)), mean(cosd(phaseDifference)));
    phaseResidual = wrapPhase( ...
        phaseDifference - candidatePhaseOffset);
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

[modelMagnitude, modelPhase] = inductorResponse( ...
    omega, effectiveResistance, inductance, capacitance);
fittedMagnitude = gain*modelMagnitude;
[magnitudeR2, magnitudeNrmse] = ...
    fitStatistics(fittedMagnitude, measuredMagnitude);
phaseResidual = wrapPhase( ...
    measuredPhase - modelPhase - phaseOffset);
fittedPhaseRmse = sqrt(mean(phaseResidual.^2));

smoothFrequency = logspace(log10(min(frequency)), ...
    log10(max(frequency)), 500);
[smoothMagnitude, smoothPhase] = inductorResponse( ...
    2*pi*smoothFrequency, effectiveResistance, inductance, capacitance);

figure('Color', 'w', 'Position', [100 100 1000 650]);
semilogx(frequency, measuredMagnitude, 'o', 'Color', [0.1 0.35 0.75], ...
    'MarkerSize', 4, 'DisplayName', 'Measured transfer magnitude');
hold on;
semilogx(smoothFrequency, gain*smoothMagnitude, 'k-', 'LineWidth', 2, ...
    'DisplayName', sprintf( ...
    'Inductor-output fit (R_{eff} = %.1f Ohm, R^2 = %.3f, NRMSE = %.2f%%)', ...
    effectiveResistance, magnitudeR2, magnitudeNrmse));
xline(1/(2*pi*sqrt(inductance*capacitance)), 'k:', ...
    'f_0', 'LabelVerticalAlignment', 'middle', ...
    'HandleVisibility', 'off');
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
semilogx(frequency, measuredPhase, 'o', 'Color', [0.1 0.35 0.75], ...
    'MarkerSize', 4, 'DisplayName', 'Measured phase');
hold on;
semilogx(smoothFrequency, ...
    wrapPhase(smoothPhase + phaseOffset), 'k-', 'LineWidth', 2, ...
    'DisplayName', sprintf( ...
    'Inductor-output fit (R_{eff} = %.1f Ohm, phase RMSE = %.2f deg)', ...
    effectiveResistance, fittedPhaseRmse));
xline(1/(2*pi*sqrt(inductance*capacitance)), 'k:', ...
    'f_0', 'LabelVerticalAlignment', 'middle', ...
    'HandleVisibility', 'off');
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

function [magnitude, phase] = inductorResponse( ...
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
