clear;
clc;
close all;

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
opts = detectImportOptions('Capstone Data drevne.csv', 'DecimalSeparator', ',');
opts.VariableNamingRule = "preserve";
T = readtable('Capstone Data drevne.csv', opts);

% Shared peak/smoothing settings
prom_v = 2.0;
win_v  = 500;
prom1  = 0.05;
prom2  = 0.05;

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
Frequency_5 = env_upper_v5 ./ 2.47;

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

% Phase shift vs. Frequency
n_peaks_5 = min(numel(t_max1_5), numel(t_max2_5));
t_peaks_5 = t_max1_5(1:n_peaks_5);
dt_peaks_5 = t_max2_5(1:n_peaks_5) - t_peaks_5;

n_cycles_5 = min(n_peaks_5, numel(period_from_peaks_5));
phase_rad_5 = 2 * pi * (dt_peaks_5(1:n_cycles_5) ./ period_from_peaks_5(1:n_cycles_5));
freq_at_peaks_5 = interp1(t5, Frequency_5, t_peaks_5(1:n_cycles_5), 'linear', 'extrap');

figure;
plot(freq_at_peaks_5, phase_rad_5, 'mo-', 'LineWidth', 1.2);
xlabel('Frequency [rad/s]');
ylabel('Phase (rad) = 2\pi \cdot \Delta t / T');
title('Phase Shift vs. Frequency (5 mm)');
xlim([0 12]);
grid on;

%Theoretical curve 5 mm
w = 4.57;
z = 0.18;
theta5 = atan2(2*z*w*freq_at_peaks_5, w^2 - freq_at_peaks_5.^2);

figure
hold on
plot(freq_at_peaks_5, phase_rad_5, 'bx', 'LineWidth', 1.2);
plot(freq_at_peaks_5,theta5,'r','LineWidth',1.2)
xlabel('Frequency [Rad/s]')
ylabel('Phaseangle \phi [Rad]')
title("Experimental versus Theoretical Phaseangle \phi (\zeta = 0.19)")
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
Frequency_35 = env_upper_v35 ./ 2.47;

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

% Phase shift vs. Frequency
n_peaks_35 = min(numel(t_max1_35), numel(t_max2_35));
t_peaks_35 = t_max1_35(1:n_peaks_35);
dt_peaks_35 = t_max2_35(1:n_peaks_35) - t_peaks_35;

n_cycles_35 = min(n_peaks_35, numel(period_from_peaks_35));
phase_rad_35 = 2 * pi * (dt_peaks_35(1:n_cycles_35) ./ period_from_peaks_35(1:n_cycles_35));
freq_at_peaks_35 = interp1(t35, Frequency_35, t_peaks_35(1:n_cycles_35), 'linear', 'extrap');

figure;
plot(freq_at_peaks_35, phase_rad_35, 'bo-', 'LineWidth', 1.2);
xlabel('Frequency (rad/s)');
ylabel('Phase (rad) = 2\pi \cdot \Delta t / T');
title('Phase Shift vs. Frequency (3.5 mm)');
xlim([0 12]);
grid on;


%Theoretical curve 3.5 mm
w = 4.57;
z = 0.425;
theta35 = atan2(2*z*w*freq_at_peaks_35, w^2 - freq_at_peaks_35.^2);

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
Frequency_65 = env_upper_v65 ./ 2.47;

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

% Match each peak in Angle165 to the closest peak in Angle265 (avoids 2*pi index shift)
n_cycles_65 = numel(period_from_peaks_65);
t_peaks_65 = t_max1_65(1:n_cycles_65);
dt_peaks_65 = zeros(n_cycles_65, 1);

for k = 1:n_cycles_65
    [~, closest_idx] = min(abs(t_max2_65 - t_peaks_65(k)));
    dt_peaks_65(k) = t_max2_65(closest_idx) - t_peaks_65(k);
end

phase_rad_65 = 2 * pi * (dt_peaks_65 ./ period_from_peaks_65);

% Keep phase wrapped cleanly into [0, 2*pi) (or use mod(phase_rad_65 + pi, 2*pi) - pi for [-pi, pi])
% If dt is slightly negative at low frequency (near 0), wrap small negative noise near 0 instead of 2*pi:
phase_rad_65 = mod(phase_rad_65 + pi/2, 2*pi) - pi/2;

freq_at_peaks_65 = interp1(t65, Frequency_65, t_peaks_65, 'linear', 'extrap');

figure;
plot(freq_at_peaks_65, phase_rad_65, 'go-', 'LineWidth', 1.2);
xlabel('Frequency (rad/s)');
ylabel('Phase (rad) = 2\pi \cdot \Delta t / T');
title('Phase Shift vs. Frequency (6.5 mm)');
xlim([0 12]);
grid on;

%Theoretical curve 6.5 mm
w = 4.57;
z = 0.16;
theta65 = atan2(2*z*w*freq_at_peaks_65, w^2 - freq_at_peaks_65.^2);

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
%% 5. Combined Comparison Plot (All Three Datasets)
%% ========================================================================
%% 65. Resonancefrequency

[maxA35, idxA35] = max(env_upper_v35);

[maxA5, idxA5] = max(env_upper_v5);

[maxA65, idxA65] = max(env_upper_v65);

% Pool all three experimental datasets into (Frequency, Amplitude) pairs
freq_all = [Frequency_35(:); Frequency_5(:); Frequency_65(:)];
amp_all = [env_upper_v35(:); env_upper_v5(:); env_upper_v65(:)];

% Remove any NaN/Inf values before binning
valid = isfinite(freq_all) & isfinite(amp_all);
freq_all = freq_all(valid);
amp_all  = amp_all(valid);

% Define 2D bin edges (adjust ranges/bin counts to match your data)
x_edges = linspace(0, 12, 81);   % 80 frequency bins from 0 to 12 rad/s
y_edges = linspace(0, max(amp_all) * 1.05, 81);

% Compute 2D point counts per bin
[counts, x_ed, y_ed] = histcounts2(freq_all, amp_all, x_edges, y_edges);
x_centers = 0.5 * (x_ed(1:end-1) + x_ed(2:end));
y_centers = 0.5 * (y_ed(1:end-1) + y_ed(2:end));

% Optional: set zero-count bins to NaN so empty areas stay clean white
counts_plot = counts';
counts_plot(counts_plot == 0) = NaN;

figure;
hold on;

% Draw 2D density heatmap (darker shade = more points)
h_hm = imagesc(x_centers, y_centers, counts_plot, 'AlphaData', ~isnan(counts_plot));
set(gca, 'YDir', 'normal');

% Custom light-to-dark blue colormap so higher point density is darker
n_shades = 256;
dark_blue  = [0.05 0.15 0.45];
light_blue = [0.85 0.92 1.00];
cmap = [linspace(light_blue(1), dark_blue(1), n_shades)', ...
        linspace(light_blue(2), dark_blue(2), n_shades)', ...
        linspace(light_blue(3), dark_blue(3), n_shades)'];
colormap(gca, cmap);

cb = colorbar;
cb.Label.String = 'Point Density (Count per Bin)';

% Overlay theoretical curves
h235 = plot(freq_at_peaks_35, theta35, 'r', 'LineWidth', 2, 'DisplayName', 'Theory 3.5 mm');
h235 = plot(freq_at_peaks_5, theta5, 'r', 'LineWidth', 2, 'DisplayName', 'Theory 5 mm');
h265 = plot(freq_at_peaks_65, theta65, 'r', 'LineWidth', 2, 'DisplayName', 'Theory 6.5 mm');


xlim([x_edges(1) x_edges(end)]);
ylim([y_edges(1) y_edges(end)]);
xlabel('Frequency [Rad/s]');
ylabel('Amplitude [Rad]');
title('Measured Point Density Heatmap & Theoretical Curves');
grid on;
%box on;
%legend([h235 h25 h265], 'Location', 'best');
hold off;