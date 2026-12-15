clear;
clc;
close all;

set(groot, ...
    'DefaultFigureColor', 'w', ...
    'DefaultAxesColor', 'w', ...
    'DefaultAxesColorOrder', [0 0.45 0.74; 0.85 0.33 0.10; 0.47 0.67 0.19], ...
    'DefaultAxesXColor', [0.2 0.2 0.2], ...
    'DefaultAxesYColor', [0.2 0.2 0.2], ...
    'DefaultTextColor', [0.2 0.2 0.2], ...
    'DefaultLegendColor', 'w', ...
    'DefaultLegendTextColor', [0.2 0.2 0.2], ...
    'DefaultLineLineWidth', 1.5);

%% 1. Import Data
scriptDir = fileparts(mfilename('fullpath'));
dataFile = fullfile(scriptDir, 'Capstone Data drevne.csv');
opts = detectImportOptions(dataFile, 'DecimalSeparator', ',');
opts.VariableNamingRule = "preserve";
T = readtable(dataFile, opts);

% Shared peak/smoothing settings
prom_v = 2.0;
win_v  = 500;
prom1  = 0.05;
prom2  = 0.05;
driveAngleAmplitude = 2.47; % assumed drive angle amplitude [rad]
omega0 = 4.57; % rad/s
zeta5 = 0.18;
zeta35 = 0.425;
zeta65 = 0.16;

%% ========================================================================
%% 2. 5 mm Dataset
%% ========================================================================
t5 = T.("Time (s) 5 mm drevne");
VelocityDriven5 = T.("Angular Velocity, Ch P1 (rad/s) 5 mm drevne");
Angle15 = T.("Angle, Ch P1 (rad) 5 mm drevne");
Angle25 = T.("Angle, Ch P2 (rad) 5 mm drevne");

valid_5 = ~isnan(t5) & ~isnan(VelocityDriven5) & ~isnan(Angle15) & ~isnan(Angle25) & (t5 <= 990);
t5 = t5(valid_5);
VelocityDriven5 = VelocityDriven5(valid_5);
Angle15 = Angle15(valid_5);
Angle25 = Angle25(valid_5);

% Frequency from upper envelope of VelocityDriven5
max_idx_v5 = islocalmax(VelocityDriven5, 'MinProminence', prom_v);
env_upper_v5 = interp1(t5(max_idx_v5), VelocityDriven5(max_idx_v5), t5, 'pchip', 'extrap');
env_upper_v5 = smoothdata(env_upper_v5, 'gaussian', win_v);
Frequency_5 = env_upper_v5 ./ driveAngleAmplitude;

% Extrema of Angle15 and Angle25
max1_mask_5 = islocalmax(Angle15, 'SamplePoints', t5, 'MinProminence', prom1);
min1_mask_5 = islocalmin(Angle15, 'SamplePoints', t5, 'MinProminence', prom1);
max2_mask_5 = islocalmax(Angle25, 'SamplePoints', t5, 'MinProminence', prom2);
min2_mask_5 = islocalmin(Angle25, 'SamplePoints', t5, 'MinProminence', prom2);

t_max1_5 = t5(find(max1_mask_5));
t_min1_5 = t5(find(min1_mask_5));
t_max2_5 = t5(find(max2_mask_5));

% Period of Angle15
period_from_peaks_5 = diff(t_max1_5);
period_from_troughs_5 = diff(t_min1_5);
mean_period_15 = mean([period_from_peaks_5; period_from_troughs_5]);

% Match each reference peak to the closest response peak and wrap by one cycle.
[t_peaks_5, phase_rad_5, freq_at_peaks_5] = calculatePhaseResponse( ...
    t_max1_5, t_max2_5, t5, Frequency_5);

figure;
plot(freq_at_peaks_5, phase_rad_5, 'mo-', 'LineWidth', 1.2);
xlabel('Frequency [rad/s]');
ylabel('Phase lag magnitude [rad] = |2\pi \cdot \Delta t / T|');
title('Phase Shift vs. Frequency (5 mm)');
xlim([0 12]);
grid on;

% Theoretical phase response for the 5 mm dataset
theta5 = atan2(2*zeta5*omega0*freq_at_peaks_5, ...
    omega0^2 - freq_at_peaks_5.^2);

figure
hold on
plot(freq_at_peaks_5, phase_rad_5, 'bx', 'LineWidth', 1.2);
plot(freq_at_peaks_5,theta5,'r','LineWidth',1.2)
xlabel('Frequency [Rad/s]')
ylabel('Phaseangle \phi [Rad]')
title("Experimental versus Theoretical Phaseangle \phi (\zeta = 0.18)")
hold off
fig = gcf;
fig.Color = 'w';
ax = gca;
ax.Color = 'w';
ax.XColor = [0.2 0.2 0.2];
ax.YColor = [0.2 0.2 0.2];
ax.GridColor = [0.7 0.7 0.7];
ax.GridAlpha = 1;
ax.GridLineStyle = '-';
grid(ax, 'on');

%% ========================================================================
%% 3. 3.5 mm Dataset
%% ========================================================================
t35 = T.("Time (s) 3.5 mm drevne");
VelocityDriven35 = T.("Angular Velocity, Ch P1 (rad/s) 3.5 mm drevne");
Angle135 = T.("Angle, Ch P1 (rad) 3.5 mm drevne");
Angle235 = T.("Angle, Ch P2 (rad) 3.5 mm drevne");

valid_35 = ~isnan(t35) & ~isnan(VelocityDriven35) & ~isnan(Angle135) & ~isnan(Angle235) & (t35 <= 990);
t35 = t35(valid_35);
VelocityDriven35 = VelocityDriven35(valid_35);
Angle135 = Angle135(valid_35);
Angle235 = Angle235(valid_35);

% Frequency from upper envelope of VelocityDriven35
max_idx_v35 = islocalmax(VelocityDriven35, 'MinProminence', prom_v);
env_upper_v35 = interp1(t35(max_idx_v35), VelocityDriven35(max_idx_v35), t35, 'pchip', 'extrap');
env_upper_v35 = smoothdata(env_upper_v35, 'gaussian', win_v);
Frequency_35 = env_upper_v35 ./ driveAngleAmplitude;

% Extrema of Angle135 and Angle235
% Extrema of Angle135 and Angle235
max1_mask_35 = islocalmax(Angle135, 'SamplePoints', t35, 'MinProminence', prom1);
min1_mask_35 = islocalmin(Angle135, 'SamplePoints', t35, 'MinProminence', prom1);
max2_mask_35 = islocalmax(Angle235, 'SamplePoints', t35, 'MinProminence', prom2);
min2_mask_35 = islocalmin(Angle235, 'SamplePoints', t35, 'MinProminence', prom2);

t_max1_35 = t35(find(max1_mask_35));
t_min1_35 = t35(find(min1_mask_35));
t_max2_35 = t35(find(max2_mask_35));


% Period of Angle135
period_from_peaks_35 = diff(t_max1_35);
period_from_troughs_35 = diff(t_min1_35);
mean_period_135 = mean([period_from_peaks_35; period_from_troughs_35]);

% Match each reference peak to the closest response peak and wrap by one cycle.
[t_peaks_35, phase_rad_35, freq_at_peaks_35] = calculatePhaseResponse( ...
    t_max1_35, t_max2_35, t35, Frequency_35);

figure;
plot(freq_at_peaks_35, phase_rad_35, 'bo-', 'LineWidth', 1.2);
xlabel('Frequency (rad/s)');
ylabel('Phase lag magnitude [rad] = |2\pi \cdot \Delta t / T|');
title('Phase Shift vs. Frequency (3.5 mm)');
xlim([0 12]);
grid on;


% Theoretical phase response for the 3.5 mm dataset
theta35 = atan2(2*zeta35*omega0*freq_at_peaks_35, ...
    omega0^2 - freq_at_peaks_35.^2);

figure
hold on
plot(freq_at_peaks_35, phase_rad_35, 'bx', 'LineWidth', 1.2);
plot(freq_at_peaks_35,theta35,'r','LineWidth',1.2)
xlabel('Frequency [Rad/s]')
ylabel('Phaseangle \phi [Rad]')
title("Experimental versus Theoretical Phaseangle \phi (\zeta = 0.425)")
fig = gcf;
fig.Color = 'w';
ax = gca;
ax.Color = 'w';
ax.XColor = [0.2 0.2 0.2];
ax.YColor = [0.2 0.2 0.2];
ax.GridColor = [0.7 0.7 0.7];
ax.GridAlpha = 1;
ax.GridLineStyle = '-';
grid(ax, 'on');
hold off

%% ========================================================================
%% 4. 6.5 mm Dataset
%% ========================================================================
%% ========================================================================
%% 4. 6.5 mm Dataset (Fixed Peak Alignment)
%% ========================================================================
t65 = T.("Time (s) 6.5 mm drevne");
VelocityDriven65 = T.("Angular Velocity, Ch P1 (rad/s) 6.5 mm drevne");
Angle165 = T.("Angle, Ch P1 (rad) 6.5 mm drevne");
Angle265 = T.("Angle, Ch P2 (rad) 6.5 mm drevne");

valid_65 = ~isnan(t65) & ~isnan(VelocityDriven65) & ~isnan(Angle165) & ~isnan(Angle265) & (t65 <= 990);
t65 = t65(valid_65);
VelocityDriven65 = VelocityDriven65(valid_65);
Angle165 = Angle165(valid_65);
Angle265 = Angle265(valid_65);

% Frequency from upper envelope of VelocityDriven65
max_idx_v65 = islocalmax(VelocityDriven65, 'MinProminence', prom_v);
env_upper_v65 = interp1(t65(max_idx_v65), VelocityDriven65(max_idx_v65), t65, 'pchip', 'extrap');
env_upper_v65 = smoothdata(env_upper_v65, 'gaussian', win_v);
Frequency_65 = env_upper_v65 ./ driveAngleAmplitude;

% Extrema of Angle165 and Angle265
% Extrema of Angle165 and Angle265
max1_mask_65 = islocalmax(Angle165, 'SamplePoints', t65, 'MinProminence', prom1);
min1_mask_65 = islocalmin(Angle165, 'SamplePoints', t65, 'MinProminence', prom1);
max2_mask_65 = islocalmax(Angle265, 'SamplePoints', t65, 'MinProminence', prom2);
min2_mask_65 = islocalmin(Angle265, 'SamplePoints', t65, 'MinProminence', prom2);

t_max1_65 = t65(max1_mask_65);
t_min1_65 = t65(min1_mask_65);
t_max2_65 = t65(max2_mask_65);


% Period of Angle165
period_from_peaks_65 = diff(t_max1_65);
period_from_troughs_65 = diff(t_min1_65);
mean_period_165 = mean([period_from_peaks_65; period_from_troughs_65]);

% Match each reference peak to the closest response peak and wrap by one cycle.
[t_peaks_65, phase_rad_65, freq_at_peaks_65] = calculatePhaseResponse( ...
    t_max1_65, t_max2_65, t65, Frequency_65);

figure;
plot(freq_at_peaks_65, phase_rad_65, 'go-', 'LineWidth', 1.2);
xlabel('Frequency (rad/s)');
ylabel('Phase lag magnitude [rad] = |2\pi \cdot \Delta t / T|');
title('Phase Shift vs. Frequency (6.5 mm)');
xlim([0 12]);
grid on;

% Theoretical phase response for the 6.5 mm dataset
theta65 = atan2(2*zeta65*omega0*freq_at_peaks_65, ...
    omega0^2 - freq_at_peaks_65.^2);

figure
hold on
plot(freq_at_peaks_65, phase_rad_65, 'bx', 'LineWidth', 1.2);
plot(freq_at_peaks_65,theta65,'r','LineWidth',1.2)
xlabel('Frequency [Rad/s]')
ylabel('Phaseangle \phi [Rad]')
title("Experimental versus Theoretical Phaseangle \phi (\zeta = 0.16)")
hold off
fig = gcf;
fig.Color = 'w';
ax = gca;
ax.Color = 'w';
ax.XColor = [0.2 0.2 0.2];
ax.YColor = [0.2 0.2 0.2];
ax.GridColor = [0.7 0.7 0.7];
ax.GridAlpha = 1;
ax.GridLineStyle = '-';
grid(ax, 'on');

%% ========================================================================
%% 5. Combined Phase Comparison (All Three Datasets)
%% ========================================================================
omegaData = {freq_at_peaks_35, freq_at_peaks_5, freq_at_peaks_65};
phaseData = {phase_rad_35, phase_rad_5, phase_rad_65};
datasetNames = {'3.5 mm', '5 mm', '6.5 mm'};
datasetZeta = [zeta35, zeta5, zeta65];
datasetColors = [0.00 0.45 0.74; 0.85 0.33 0.10; 0.47 0.67 0.19];
omegaGrid = linspace(0, 12, 500);
omegaEdges = 0:0.15:12;
phaseEdges = linspace(0, pi, 51);
curveBandRad = 0.35;

figure;
ax = axes;
hold(ax, 'on');

for datasetIdx = 1:numel(datasetNames)
    omega = omegaData{datasetIdx}(:);
    phase = phaseData{datasetIdx}(:);
    zeta = datasetZeta(datasetIdx);
    color = datasetColors(datasetIdx, :);
    modelAtData = atan2(2*zeta*omega0*omega, omega0^2 - omega.^2);
    valid = isfinite(omega) & isfinite(phase) & ...
        omega >= omegaEdges(1) & omega <= omegaEdges(end) & ...
        phase >= 0 & phase <= pi;
    followsCurve = valid & abs(phase - modelAtData) <= curveBandRad;
    outsideFitBand = valid & ~followsCurve;

    % Keep off-curve measurements visible but faint; aggregate only in-band points.
    scatter(ax, omega(outsideFitBand), phase(outsideFitBand), 8, color, ...
        'filled', 'MarkerFaceAlpha', 0.10, 'MarkerEdgeAlpha', 0.10, ...
        'HandleVisibility', 'off');

    binCounts = histcounts2(omega(followsCurve), phase(followsCurve), ...
        omegaEdges, phaseEdges);
    [frequencyBin, phaseBin] = find(binCounts > 0);
    pointCounts = binCounts(binCounts > 0);
    omegaCenters = (omegaEdges(1:end-1) + omegaEdges(2:end)) / 2;
    phaseCenters = (phaseEdges(1:end-1) + phaseEdges(2:end)) / 2;
    markerSizes = min(90, 14 + 12 * sqrt(pointCounts));

    scatter(ax, omegaCenters(frequencyBin), phaseCenters(phaseBin), ...
        markerSizes, repmat(color, numel(pointCounts), 1), 'filled', ...
        'MarkerFaceAlpha', 0.72, 'MarkerEdgeColor', color, ...
        'DisplayName', [datasetNames{datasetIdx} ' measurements']);

    theoryPhase = atan2(2*zeta*omega0*omegaGrid, omega0^2 - omegaGrid.^2);
    plot(ax, omegaGrid, theoryPhase, '-', 'Color', color, 'LineWidth', 2.2, ...
        'DisplayName', sprintf('%s theory (\\omega_0 = %.2f, \\zeta = %.3f)', ...
        datasetNames{datasetIdx}, omega0, zeta));
end

xlim(ax, [omegaEdges(1) omegaEdges(end)]);
ylim(ax, [0 pi]);
xlabel(ax, 'Angular frequency \omega [rad/s]');
ylabel(ax, 'Phase lag magnitude [rad]');
title(ax, {'Combined phase response and theoretical curves', ...
    'Larger markers group more in-band measurements; off-band points are faint'});
legend(ax, 'Location', 'best');
grid(ax, 'on');
box(ax, 'on');
hold(ax, 'off');
fig = gcf;
fig.Color = 'w';
ax.Color = 'w';
ax.XColor = [0.2 0.2 0.2];
ax.YColor = [0.2 0.2 0.2];
ax.GridColor = [0.7 0.7 0.7];
exportgraphics(fig, fullfile(scriptDir, 'CombinedPhaseResponse.pdf'), 'ContentType', 'vector');

function [tPeaks, phaseRad, frequencyAtPeaks] = calculatePhaseResponse( ...
    referencePeaks, responsePeaks, time, frequency)
referencePeaks = referencePeaks(:);
responsePeaks = responsePeaks(:);
if numel(referencePeaks) < 2 || isempty(responsePeaks)
    error('PhaseResponse:InsufficientPeaks', ...
        'At least two reference peaks and one response peak are required.');
end

nCycles = numel(referencePeaks) - 1;
tPeaks = referencePeaks(1:nCycles);
period = diff(referencePeaks);
phaseRad = zeros(nCycles, 1);

for cycleIdx = 1:nCycles
    [~, closestIdx] = min(abs(responsePeaks - tPeaks(cycleIdx)));
    deltaTime = responsePeaks(closestIdx) - tPeaks(cycleIdx);
    deltaTime = mod(deltaTime + period(cycleIdx)/2, period(cycleIdx)) ...
        - period(cycleIdx)/2;
    phaseRad(cycleIdx) = min(abs(2*pi*deltaTime/period(cycleIdx)), pi);
end

frequencyAtPeaks = interp1(time, frequency, tPeaks, 'linear', 'extrap');
end