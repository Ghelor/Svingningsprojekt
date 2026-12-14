clear;
clc;
close all;

set(groot, ...
    'DefaultFigureColor', 'w', ...
    'DefaultAxesColorOrder', [0 0.45 0.74; 0.85 0.33 0.10; 0.47 0.67 0.19], ...
    'DefaultAxesXColor', [0.2 0.2 0.2], ...
    'DefaultAxesYColor', [0.2 0.2 0.2], ...
    'DefaultTextColor', [0.2 0.2 0.2], ...
    'DefaultLineLineWidth', 1.5)


%% 1. Import data
opts = detectImportOptions('Capstone Data drevne.csv', 'DecimalSeparator', ',');
opts.VariableNamingRule = "preserve";
T = readtable('Capstone Data drevne.csv', opts);

%% 2. 5 mm Dataset (z = 0.16)
TimeDriven5 = T.("Time (s) 5 mm drevne");
VelocityDriven5 = T.("Angular Velocity, Ch P1 (rad/s) 5 mm drevne");
AngleDriven5 = T.("Angle, Ch P2 (rad) 5 mm drevne");

idx_5 = TimeDriven5 <= 990;
t_trim_5 = TimeDriven5(idx_5);
v_trim_5 = VelocityDriven5(idx_5);
angle_trim_5 = AngleDriven5(idx_5);

prom_v = 2.0;
win_v = 500;
max_idx_v5 = islocalmax(v_trim_5, 'MinProminence', prom_v);
min_idx_v5 = islocalmin(v_trim_5, 'MinProminence', prom_v);

env_upper_v5 = interp1(t_trim_5(max_idx_v5), v_trim_5(max_idx_v5), t_trim_5, 'pchip', 'extrap');
env_lower_v5 = interp1(t_trim_5(min_idx_v5), v_trim_5(min_idx_v5), t_trim_5, 'pchip', 'extrap');
env_upper_v5 = smoothdata(env_upper_v5, 'gaussian', win_v);
env_lower_v5 = smoothdata(env_lower_v5, 'gaussian', win_v);

figure('color','w');
plot(t_trim_5, v_trim_5, 'Color', [0.55 0.7 0.9]); hold on;
plot(t_trim_5, env_upper_v5, 'r', 'LineWidth', 1.5);
plot(t_trim_5, env_lower_v5, 'g', 'LineWidth', 1.5);
ax = gca;
ax.Color = [1 1 1];
ax.GridColor = [0.6 0.6 0.6];
ax.GridAlpha = 1;
ax.GridLineStyle = '-';
grid on
hold off;
xlabel('Time (s)');
ylabel('Angular Velocity (rad/s)');
title('Angular Velocity and Envelopes');
xlim([0 990]);
legend('VelocityDriven5', 'Upper Envelope', 'Lower Envelope', 'Location', 'best');

prom_a = 0.1;
max_idx_a5 = islocalmax(angle_trim_5, 'MinProminence', prom_a);
env_upper_a5 = interp1(t_trim_5(max_idx_a5), angle_trim_5(max_idx_a5), t_trim_5, 'pchip', 'extrap');
env_upper_a5 = smoothdata(env_upper_a5, 'gaussian', 1000);
Frequency_5 = env_upper_v5 ./ 2.47;

figure;
plot(Frequency_5, env_upper_a5, 'r', 'LineWidth', 2);
ax = gca;
ax.Color = [1 1 1];
ax.GridColor = [0.6 0.6 0.6];
ax.GridAlpha = 1;
ax.GridLineStyle = '-';
xlabel('Upper Envelope Angular Velocity (rad/s)');
ylabel('Angle');
title('5 mm: Angle Envelope vs. Frequency');
xlim([0 12]);
ylim([0 3]);
grid on;

w = 4.578033;
f_0 = w;

z_5 = 0.18;
y_5 = ((f_0./((-Frequency_5.^2+w.^2).^2+(2*z_5*w*Frequency_5).^2).^0.5)./(f_0./((-0.^2+w.^2).^2+(2*z_5*w*0).^2).^0.5));

[maxA5, idxA5] = max(env_upper_a5);
freqA5 = Frequency_5(idxA5);

wr5 = sqrt(1-2*z_5^2)*w;
fprintf('%.6f\n', wr5)

figure;
hold on;
h15 = plot(Frequency_5, env_upper_a5, 'bx', 'LineWidth', 2);
h25 = plot(Frequency_5, y_5, 'r', 'LineWidth', 2);
h35 = xline(wr5, '--r',  'LineWidth', 1.5);
h45 = xline(freqA5, '--b','LineWidth',1.5);
xlabel('Frequency [Rad/s]');
ylabel('Amplitude [Rad]');
title('5 mm: Fit Comparison (\zeta = 0.18)');
ax = gca;
ax.Color = [1 1 1];
ax.GridColor = [0.6 0.6 0.6];
ax.GridAlpha = 1;
ax.GridLineStyle = '-';
grid on

lgd = legend([h15 h25 h35 h45], ...
    {'Measured Amplitude', 'Theoretical Amplitude', 'Theoretical Resonancefrequency', 'Experimental Resonancefrequency'}, ...
    'Location', 'southwest', ...
    'Color', [1 1 1], ...
    'TextColor', [0.2 0.2 0.2], ...
    'EdgeColor', [0.6 0.6 0.6]);

lgd.Box = 'on';
lgd.IconColumnWidth = 12;
hold off;

%% 3. 3.5 mm Dataset (z = 0.4)
TimeDriven35 = T.("Time (s) 3.5 mm drevne");
VelocityDriven35 = T.("Angular Velocity, Ch P1 (rad/s) 3.5 mm drevne");
AngleDriven35 = T.("Angle, Ch P2 (rad) 3.5 mm drevne");

idx_35 = TimeDriven35 <= 990;
t_trim_35 = TimeDriven35(idx_35);
v_trim_35 = VelocityDriven35(idx_35);
angle_trim_35 = AngleDriven35(idx_35);

max_idx_v35 = islocalmax(v_trim_35, 'MinProminence', prom_v);
min_idx_v35 = islocalmin(v_trim_35, 'MinProminence', prom_v);

env_upper_v35 = interp1(t_trim_35(max_idx_v35), v_trim_35(max_idx_v35), t_trim_35, 'pchip', 'extrap');
env_lower_v35 = interp1(t_trim_35(min_idx_v35), v_trim_35(min_idx_v35), t_trim_35, 'pchip', 'extrap');
env_upper_v35 = smoothdata(env_upper_v35, 'gaussian', win_v);
env_lower_v35 = smoothdata(env_lower_v35, 'gaussian', win_v);

figure;
plot(t_trim_35, v_trim_35, 'Color', [0.55 0.7 0.9]); hold on;
plot(t_trim_35, env_upper_v35, 'r', 'LineWidth', 1.5);
plot(t_trim_35, env_lower_v35, 'g', 'LineWidth', 1.5);
ax = gca;
ax.Color = [1 1 1];
ax.GridColor = [0.6 0.6 0.6];
ax.GridAlpha = 1;
ax.GridLineStyle = '-';
grid on
hold off;
xlabel('Time (s)');
ylabel('Angular Velocity (rad/s)');
title('3.5 mm: Velocity and Envelopes');
xlim([0 990]);
legend('VelocityDriven35', 'Upper Envelope', 'Lower Envelope', 'Location', 'best');

max_idx_a35 = islocalmax(angle_trim_35, 'MinProminence', prom_a);
env_upper_a35 = interp1(t_trim_35(max_idx_a35), angle_trim_35(max_idx_a35), t_trim_35, 'pchip', 'extrap');
env_upper_a35 = smoothdata(env_upper_a35, 'gaussian', 1000);
Frequency_35 = env_upper_v35 ./ 2.47;

figure;
plot(Frequency_35, env_upper_a35, 'r', 'LineWidth', 2);
xlabel('Upper Envelope Angular Velocity (rad/s)');
ylabel('Angle');
title('3.5 mm: Angle Envelope vs. Frequency');
xlim([0 12]);
ylim([0 3]);
ax = gca;
ax.Color = [1 1 1];
ax.GridColor = [0.6 0.6 0.6];
ax.GridAlpha = 1;
ax.GridLineStyle = '-';
grid on

z_35 = 0.425;
y_35 = ((f_0./((-Frequency_35.^2+w.^2).^2+(2*z_35*w*Frequency_35).^2).^0.5)./(f_0./((-0.^2+w.^2).^2+(2*z_35*w*0).^2).^0.5));

wr35 = sqrt(1-2*z_35^2)*w;
fprintf('%.6f\n', wr35)

[maxA35, idxA35] = max(env_upper_a35);
freqA35 = Frequency_35(idxA35);

figure;
hold on;
h135 = plot(Frequency_35, env_upper_a35, 'bx', 'LineWidth', 2);
h235 = plot(Frequency_35, y_35, 'r', 'LineWidth', 2);
h335 = xline(wr35, '--r',  'LineWidth', 1.5);
h435 = xline(freqA35, '--b','LineWidth',1.5);
xlabel('Frequency [Rad/s]');
ylabel('Amplitude [Rad]');
title('Theoretical Versus Experimental Amplitude (\zeta = 0.425)');
ax = gca;
ax.Color = [1 1 1];
ax.GridColor = [0.6 0.6 0.6];
ax.GridAlpha = 1;
ax.GridLineStyle = '-';
lgd = legend([h135 h235 h335 h435], ...
    {'Measured Amplitude', 'Theoretical Amplitude', 'Theoretical Resonancefrequency', 'Experimental Resonancefrequency'}, ...
    'Location', 'southwest', ...
    'Color', [1 1 1], ...
    'TextColor', [0.2 0.2 0.2], ...
    'EdgeColor', [0.6 0.6 0.6]);

lgd.Box = 'on';

grid on
hold off;

%% 4. 65 mm Dataset (z = 0.2)
TimeDriven65 = T.("Time (s) 6.5 mm drevne");
VelocityDriven65 = T.("Angular Velocity, Ch P1 (rad/s) 6.5 mm drevne");
AngleDriven65 = T.("Angle, Ch P2 (rad) 6.5 mm drevne");

idx_65 = TimeDriven65 <= 990;
t_trim_65 = TimeDriven65(idx_65);
v_trim_65 = VelocityDriven65(idx_65);
angle_trim_65 = AngleDriven65(idx_65);

max_idx_v65 = islocalmax(v_trim_65, 'MinProminence', prom_v);
min_idx_v65 = islocalmin(v_trim_65, 'MinProminence', prom_v);

env_upper_v65 = interp1(t_trim_65(max_idx_v65), v_trim_65(max_idx_v65), t_trim_65, 'pchip', 'extrap');
env_lower_v65 = interp1(t_trim_65(min_idx_v65), v_trim_65(min_idx_v65), t_trim_65, 'pchip', 'extrap');
env_upper_v65 = smoothdata(env_upper_v65, 'gaussian', win_v);
env_lower_v65 = smoothdata(env_lower_v65, 'gaussian', win_v);

figure;
plot(t_trim_65, v_trim_65, 'Color', [0.55 0.7 0.9]); hold on;
plot(t_trim_65, env_upper_v65, 'r', 'LineWidth', 1.5);
plot(t_trim_65, env_lower_v65, 'g', 'LineWidth', 1.5);
ax = gca;
ax.Color = [1 1 1];
ax.GridColor = [0.6 0.6 0.6];
ax.GridAlpha = 1;
ax.GridLineStyle = '-';
grid on
hold off;
xlabel('Time (s)');
ylabel('Angular Velocity (rad/s)');
title('65 mm: Velocity and Envelopes');
xlim([0 990]);
legend('VelocityDriven65', 'Upper Envelope', 'Lower Envelope', 'Location', 'best');

max_idx_a65 = islocalmax(angle_trim_65, 'MinProminence', prom_a);
env_upper_a65 = interp1(t_trim_65(max_idx_a65), angle_trim_65(max_idx_a65), t_trim_65, 'pchip', 'extrap');
env_upper_a65 = smoothdata(env_upper_a65, 'gaussian', 1000);
Frequency_65 = env_upper_v65 ./ 2.47;

figure;
plot(Frequency_65, env_upper_a65, 'r', 'LineWidth', 2);
xlabel('Upper Envelope Angular Velocity (rad/s)');
ylabel('Angle');
title('65 mm: Angle Envelope vs. Frequency');
xlim([0 12]);
ylim([0 3]);
ax = gca;
ax.Color = [1 1 1];
ax.GridColor = [0.6 0.6 0.6];
ax.GridAlpha = 1;
ax.GridLineStyle = '-';
grid on

z_65 = 0.16;
y_65 = ((f_0./((-Frequency_65.^2+w.^2).^2+(2*z_65*w*Frequency_65).^2).^0.5)./(f_0./((-0.^2+w.^2).^2+(2*z_65*w*0).^2).^0.5));

[maxA65, idxA65] = max(env_upper_a65);
freqA65 = Frequency_65(idxA65);

wr65 = sqrt(1-2*z_65^2)*w;
fprintf('%.6f\n', wr65)

figure;
hold on;
h165 = plot(Frequency_65, env_upper_a65, 'bx', 'LineWidth', 2);
h265 = plot(Frequency_65, y_65, 'r', 'LineWidth', 2);
h365 = xline(wr65, '--r',  'LineWidth', 1.5);
h465 = xline(freqA65, '--b','LineWidth',1.5);
xlabel('Frequency [Rad/s]');
ylabel('Amplitude [Rad]');
title('65 mm: Fit Comparison (\zeta = 0.168)');
ax = gca;
ax.Color = [1 1 1];
ax.GridColor = [0.6 0.6 0.6];
ax.GridAlpha = 1;
ax.GridLineStyle = '-';
grid on

lgd = legend([h165 h265 h365 h465], ...
    {'Measured Amplitude', 'Theoretical Amplitude', 'Theoretical Resonancefrequency', 'Experimental Resonancefrequency'}, ...
    'Location', 'southwest', ...
    'Color', [1 1 1], ...
    'TextColor', [0.2 0.2 0.2], ...
    'EdgeColor', [0.6 0.6 0.6]);

lgd.Box = 'on';
lgd.IconColumnWidth = 12;
hold off;

%% 65. Resonancefrequency

fprintf('Highest point of env_upper_a35: %.6f at Frequency = %.6f rad/s\n', maxA35, freqA35);
fprintf('Highest point of env_upper_a5 : %.6f at Frequency = %.6f rad/s\n', maxA5, freqA5);
fprintf('Highest point of env_upper_a65: %.6f at Frequency = %.6f rad/s\n', maxA65, freqA65);

figure('Color','w')
hold on 
h135 = plot(Frequency_35, env_upper_a35, 'b:', 'LineWidth', 2);
h235 = plot(Frequency_35, y_35, 'b', 'LineWidth', 2);
h15 = plot(Frequency_5, env_upper_a5, 'r:', 'LineWidth', 2);
h25 = plot(Frequency_5, y_5, 'r', 'LineWidth', 2);
h165 = plot(Frequency_65, env_upper_a65, 'g:', 'LineWidth', 2);
h265 = plot(Frequency_65, y_65, 'g', 'LineWidth', 2);
xlabel('Frequency [Rad/s]');
ylabel('Amplitude [Rad]');
title('65 mm: Fit Comparison (\zeta = 0.168)');
ax = gca;
ax.Color = [1 1 1];
ax.GridColor = [0.6 0.6 0.6];
ax.GridAlpha = 1;
ax.GridLineStyle = '-';
grid on
lgd = legend([h135 h235 h15 h25 h165 h265], ...
    {'Measured Amplitude 3.5 mm', 'Theoretical Amplitude 3.5 mm | \zeta = 0.425', 'Measured Amplitude 5 mm', 'Theoretical Amplitude 5 mm | \zeta = 0.18', 'Measured Amplitude 6.5 mm', 'Theoretical Amplitude 6.5 mm | \zeta = 0.16'}, ...
    'Location', 'northeast', ...
    'Color', [1 1 1], ...
    'TextColor', [0.2 0.2 0.2], ...
    'EdgeColor', [0.6 0.6 0.6]);

lgd.Box = 'on';
lgd.IconColumnWidth = 12;
hold off;

