
clear;
clc;
close all;

%% 1. Import data

opts = detectImportOptions('Projekt data.csv', ...
    'DecimalSeparator', ',');

T = readtable('Projekt data.csv', opts);

%% 2. Extract datasets

% 5 Mm - Experiment 1 (2 datasets)
t15 = T.Time_s_5MmFrie1;
rad15 = T.Angle_ChP2_rad_5MmFrie1;

t25 = T.Time_s_5MmFrie1;
rad25 = T.Angle_ChP2_rad_5MmFrie2;

% 6.5 Mm - Experiment 2 (3 datasets)
t165 = T.Time_s_6_5MmFrie1;
rad165 = T.Angle_ChP2_rad_6_5MmFrie1;

t265 = T.Time_s_6_5MmFrie1;
rad265 = T.Angle_ChP2_rad_6_5MmFrie2;

t365 = T.Time_s_6_5MmFrie1;
rad365 = T.Angle_ChP2_rad_6_5MmFrie3;

% 5 Mm - Experiment 3 (3 datasets)
t35_1 = T.Time_s_3_5MmDrie1;

rad35_1 = T.Angle_ChP2_rad_3_5MmDrie1;

t35_2 = T.Time_s_3_5MmFrie2;

rad35_2 = T.Angle_ChP2_rad_3_5MmFrie2;

t35_3 = T.Time_s_3_5MmFrie3;

rad35_3 = T.Angle_ChP2_rad_3_5MmFrie3;
%% 3. Define starting times

t_start5 = 2.350;
t_start65 = 3.150;
t_start35 = 3.450;

%% 4. Remove invalid measurements and preceding data

% 5 Mm - Experiment 1
valid15 = isfinite(t15) & isfinite(rad15) & t15 >= t_start5;
t15 = t15(valid15);
rad15 = rad15(valid15);

valid25 = isfinite(t25) & isfinite(rad25) & t25 >= t_start5;
t25 = t25(valid25);
rad25 = rad25(valid25);

% 6.5 Mm - Experiment 2
valid165 = isfinite(t165) & isfinite(rad165) & t165 >= t_start65;
t165 = t165(valid165);
rad165 = rad165(valid165);

valid265 = isfinite(t265) & isfinite(rad265) & t265 >= t_start65;
t265 = t265(valid265);
rad265 = rad265(valid265);

valid365 = isfinite(t365) & isfinite(rad365) & t365 >= t_start65;
t365 = t365(valid365);
rad365 = rad365(valid365);

% 3.5 Mm - Experiment 3
valid35_1 = isfinite(t35_1) & isfinite(rad35_1) & t35_1 >= t_start35;
t35_1 = t35_1(valid35_1);
rad35_1 = rad35_1(valid35_1);

valid35_2 = isfinite(t35_2) & isfinite(rad35_2) & t35_2 >= t_start35;
t35_2 = t35_2(valid35_2);
rad35_2 = rad35_2(valid35_2);

valid35_3 = isfinite(t35_3) & isfinite(rad35_3) & t35_3 >= t_start35;
t35_3 = t35_3(valid35_3);
rad35_3 = rad35_3(valid35_3);

%% 5. Sort measurements according to time

[t15, order] = sort(t15);
rad15 = rad15(order);

[t25, order] = sort(t25);
rad25 = rad25(order);

[t165, order] = sort(t165);
rad165 = rad165(order);

[t265, order] = sort(t265);
rad265 = rad265(order);

[t365, order] = sort(t365);
rad365 = rad365(order);

[t35_1, order] = sort(t35_1);
rad35_1 = rad35_1(order);

[t35_2, order] = sort(t35_2);
rad35_2 = rad35_2(order);

[t35_3, order] = sort(t35_3);
rad35_3 = rad35_3(order);

%% 6. Define common time vectors

t_avg5 = t15;
t_avg65 = t165;
t_avg35 = t35_1;

%% 7. Interpolate datasets onto common time vectors

% 5 Mm
rad15_interp = rad15;
rad25_interp = interp1(t25, rad25, t_avg5, 'linear', NaN);

% 6.5 Mm
rad165_interp = rad165;
rad265_interp = interp1(t265, rad265, t_avg65, 'linear', NaN);
rad365_interp = interp1(t365, rad365, t_avg65, 'linear', NaN);

% 3.5 Mm - Experiment 3
rad35_1_interp = rad35_1;
rad35_2_interp = interp1(t35_2, rad35_2, t_avg35, 'linear', NaN);
rad35_3_interp = interp1(t35_3, rad35_3, t_avg35, 'linear', NaN);

%% 8. Calculate average angles

% 5 Mm - Experiment 1
rad_all5 = [rad15_interp, rad25_interp];
rad_avg5 = mean(rad_all5, 2, 'omitnan');

% 6.5 Mm - Experiment 2
rad_all65 = [rad165_interp, rad265_interp, rad365_interp];
rad_avg65 = mean(rad_all65, 2, 'omitnan');

% 5 Mm - Experiment 3
rad_all35 = [rad35_1_interp, rad35_2_interp, rad35_3_interp];
rad_avg35 = mean(rad_all35, 2, 'omitnan');

%% 9. Plot all three average curves in the same figure

%% 9. Shift all three curves to start at t = 0

% Find the starting time of each curve
start5 = t_avg5(1);
start65 = t_avg65(1);
start35 = t_avg35(1);

% Shift time vectors so all curves start at zero
t_avg5_shifted = t_avg5 - start5;
t_avg65_shifted = t_avg65 - start65;
t_avg35_shifted = t_avg35 - start35;


figure;
hold on;
grid on;
box on;

plot(t_avg5_shifted, rad_avg5, 'b', 'LineWidth', 2);
plot(t_avg65_shifted, rad_avg65, 'r', 'LineWidth', 2);
plot(t_avg35_shifted, rad_avg35, 'g', 'LineWidth', 2);

xlabel('Time [s]');
ylabel('Average angle [rad]');

title('Average Angle versus Time');

legend('5 Mm', ...
       '6.5 Mm', ...
       '3.5 Mm', ...
       'Location', 'best');

hold off;
