% Regenerate the standalone near-critical 136.8 Ohm transient-response plot.
scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);
plotFolder = fullfile(projectFolder, 'plots');
csvPath = fullfile(getenv('OneDrive'), ...
    'Målinger til svingningsprojektet', 'RCL kredsløbet', ...
    '1muF4,7mH136,8Ohmmåling nu med RCL i rækkefølge .csv');

if ~isfile(csvPath)
    error('CriticalDamping:MissingCsv', ...
        'Could not find the critical-damping CSV file: %s', csvPath);
end

data = readtable(csvPath, 'VariableNamingRule', 'preserve');
if width(data) < 3 || height(data) < 2
    error('CriticalDamping:InvalidCsv', ...
        'Expected time and two voltage columns in "%s".', csvPath);
end

time = data{:, 1};
channel1 = data{:, 2};
channel2 = data{:, 3};
validRows = isfinite(time) & isfinite(channel1) & isfinite(channel2);
time = time(validRows);
channel1 = channel1(validRows);
channel2 = channel2(validRows);
if numel(time) < 2 || any(diff(time) <= 0)
    error('CriticalDamping:InvalidTime', ...
        'Time values in "%s" must be finite and strictly increasing.', csvPath);
end

[largestDriveChange, driveStepIndex] = max(abs(diff(channel2)));
if largestDriveChange <= 0.1
    error('CriticalDamping:MissingTransition', ...
        'Could not identify the input transition in "%s".', csvPath);
end
firstModelSample = driveStepIndex + 1;
time = time(firstModelSample:end);
channel1 = channel1(firstModelSample:end);
channel2 = channel2(firstModelSample:end);
modelTime = time - time(1);

L = 4.7e-3;
C = 1e-6;
Rmeasured = 136.8;
Rcritical = 2*sqrt(L/C);
alpha = 14553.19;
omegaD = 985.18;

modelBasis = exp(-alpha*modelTime) .* ...
    [cos(omegaD*modelTime), sin(omegaD*modelTime)];
modelCoefficients = modelBasis\channel1;
theoreticalVoltage = modelBasis*modelCoefficients;
residuals = channel1 - theoreticalVoltage;
measuredVoltage = channel1;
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

figure('Color', 'w', 'Units', 'pixels', 'Position', [100 100 1000 760]);
layout = tiledlayout(5, 1, 'TileSpacing', 'compact', 'Padding', 'compact');
responseAxes = nexttile(layout, 1, [4 1]);
plot(responseAxes, modelTime, channel2, ...
    '-', 'Color', [0.50 0.53 0.57], 'LineWidth', 0.9, ...
    'DisplayName', 'Measured input (Channel 2)');
hold(responseAxes, 'on');
plot(responseAxes, modelTime, channel1, ...
    '-', 'Color', [0.12 0.36 0.62], 'LineWidth', 1.8, ...
    'DisplayName', 'Measured capacitor voltage');
plot(responseAxes, modelTime, theoreticalVoltage, '--', ...
    'Color', [0.85 0.35 0.16], ...
    'LineWidth', 1.8, 'DisplayName', 'Theoretical model');
grid(responseAxes, 'on');
set(responseAxes, 'Color', 'w', 'XColor', [0.2 0.2 0.2], ...
    'YColor', [0.2 0.2 0.2], 'GridColor', [0.84 0.86 0.88], ...
    'FontSize', 12, 'LineWidth', 1, 'TickDir', 'out', 'Box', 'off');
ylabel(responseAxes, 'Voltage (V)');
xlabel(responseAxes, 'Time relative to input transition (s)');
xtickformat(responseAxes, '%.4f');
responseAxes.XAxis.Exponent = 0;
title(responseAxes, sprintf('Near-critical response: R = %.1f Ohm', Rmeasured), ...
    'FontWeight', 'bold', 'Color', [0.15 0.15 0.15]);
legend(responseAxes, 'Location', 'northoutside', ...
    'Orientation', 'horizontal', 'Color', 'w', ...
    'TextColor', [0.2 0.2 0.2], 'Box', 'off');

detailsAxes = nexttile(layout);
axis(detailsAxes, 'off');
modelEquation = sprintf(['$V_C(t) = e^{-%.8g t}(' ...
    '%.8g\\cos(%.8g t) %+.8g\\sin(%.8g t))\\,\\mathrm{V}$'], ...
    alpha, modelCoefficients(1), omegaD, modelCoefficients(2), omegaD);
modelDetails = {
    sprintf(['$R = %.1f\\,\\mathrm{\\Omega},\\quad ' ...
        'R_\\mathrm{critical} = %.2f\\,\\mathrm{\\Omega}$'], ...
        Rmeasured, Rcritical)
    modelEquation
    sprintf('$A = %.8g\\,\\mathrm{V},\\quad B = %.8g\\,\\mathrm{V}$', ...
        modelCoefficients(1), modelCoefficients(2))
    sprintf('$\\tau_\\mathrm{d} = 1/\\alpha = %.8g\\,\\mathrm{s}$', 1/alpha)
    sprintf('$R^2 = %.3f,\\quad \\mathrm{NRMSE} = %.1f\\%%$', ...
        rSquared, normalizedRmse)
    };
text(detailsAxes, 0.01, 0.95, modelDetails, 'Units', 'normalized', ...
    'VerticalAlignment', 'top', 'Interpreter', 'latex', ...
    'FontSize', 12, 'Color', [0.2 0.2 0.2]);

reportPdf = fullfile(plotFolder, '23_transient_response_R136_8.pdf');
adjacentPdf = fullfile(fileparts(csvPath), ...
    '23_transient_response_R136_8.pdf');
exportgraphics(gcf, reportPdf, 'ContentType', 'vector');
exportgraphics(gcf, adjacentPdf, 'ContentType', 'vector');
