
clear;
clc;
close all;

%% 1. Import data

scriptDir = fileparts(mfilename('fullpath'));
csvPath = fullfile(scriptDir, 'Projekt%20data.csv');

opts = detectImportOptions(csvPath, ...
    'DecimalSeparator', ',');

T = readtable(csvPath, opts);

%% 2. Extract datasets

% 5 Mm - Experiment 1 (2 datasets)
t15 = T.Time_s_5MmFrie1;
rad15 = T.Angle_ChP2_rad_5MmFrie1;

t25 = T.Time_s_5MmFrie2;
rad25 = T.Angle_ChP2_rad_5MmFrie2;

t35_5mm = T.Time_s_5MmFrie3;
rad35_5mm = T.Angle_ChP2_rad_5MmFrie3;

% 6.5 Mm - Experiment 2 (3 datasets)
t165 = T.Time_s_6_5MmFrie1;
rad165 = T.Angle_ChP2_rad_6_5MmFrie1;

t265 = T.Time_s_6_5MmFrie2;
rad265 = T.Angle_ChP2_rad_6_5MmFrie2;

t365 = T.Time_s_6_5MmFrie3;
rad365 = T.Angle_ChP2_rad_6_5MmFrie3;

% 3.5 Mm - Experiment 3 (3 datasets)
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

valid35_5mm = isfinite(t35_5mm) & isfinite(rad35_5mm) & t35_5mm >= t_start5;
t35_5mm = t35_5mm(valid35_5mm);
rad35_5mm = rad35_5mm(valid35_5mm);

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

[t35_5mm, order] = sort(t35_5mm);
rad35_5mm = rad35_5mm(order);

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

%% 6. Fit and plot each individual recording

plotDampedFit(t15, rad15, '5 mm - free oscillation 1');
plotDampedFit(t25, rad25, '5 mm - free oscillation 2');
plotDampedFit(t35_5mm, rad35_5mm, '5 mm - free oscillation 3');
plotDampedFit(t165, rad165, '6.5 mm - free oscillation 1');
plotDampedFit(t265, rad265, '6.5 mm - free oscillation 2');
plotDampedFit(t365, rad365, '6.5 mm - free oscillation 3');
plotDampedFit(t35_1, rad35_1, '3.5 mm - free oscillation 1');
plotDampedFit(t35_2, rad35_2, '3.5 mm - free oscillation 2');
plotDampedFit(t35_3, rad35_3, '3.5 mm - free oscillation 3');

%% 7. Define common time vectors for the combined average plot

t_avg5 = t15;
t_avg65 = t165;
t_avg35 = t35_1;

%% 8. Interpolate datasets onto common time vectors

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

%% 9. Calculate average angles

% 5 Mm - Experiment 1
rad_all5 = [rad15_interp, rad25_interp];
rad_avg5 = mean(rad_all5, 2, 'omitnan');

% 6.5 Mm - Experiment 2
rad_all65 = [rad165_interp, rad265_interp, rad365_interp];
rad_avg65 = mean(rad_all65, 2, 'omitnan');

% 3.5 Mm - Experiment 3
rad_all35 = [rad35_1_interp, rad35_2_interp, rad35_3_interp];
rad_avg35 = mean(rad_all35, 2, 'omitnan');

%% 10. Plot the combined average curves separately from the individual fits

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

function plotDampedFit(t, theta, plotTitle)
    fitParams = fitDampedOscillation(t, theta);
    elapsedTime = t - t(1);
    fitTime = linspace(0, elapsedTime(end), 1000)';
    thetaFitSmooth = dampedOscillation(fitParams, fitTime);

    alpha = fitParams(2);
    omegaD = fitParams(3);
    omega0 = hypot(alpha, omegaD);
    zeta = alpha / omega0;

    figure;
    hold on;
    grid on;
    box on;
    plot(elapsedTime, theta, '.', 'DisplayName', 'Measurement');
    plot(fitTime, thetaFitSmooth, 'r-', 'LineWidth', 2, ...
        'DisplayName', 'Damped-oscillation fit');
    xlabel('Elapsed time [s]');
    ylabel('Angle [rad]');
    title(sprintf('%s (\\alpha = %.3g s^{-1}, \\omega_d = %.3g rad/s, \\zeta = %.3g)', ...
        plotTitle, alpha, omegaD, zeta));
    legend('Location', 'best');
    hold off;
end

function params = fitDampedOscillation(t, theta)
    t = t(:);
    theta = theta(:);
    valid = isfinite(t) & isfinite(theta);
    t = t(valid);
    theta = theta(valid);

    [t, order] = sort(t);
    theta = theta(order);
    t = t - t(1);

    if numel(t) < 5 || any(diff(t) <= 0)
        error('Each recording must contain at least five samples at distinct times.');
    end

    thetaEq0 = median(theta);
    amplitude0 = max((max(theta) - min(theta)) / 2, eps);
    sampleInterval = median(diff(t));
    centeredTheta = theta - mean(theta);
    nfft = 2^nextpow2(numel(theta));
    spectrum = abs(fft(centeredTheta, nfft));
    frequencies = (0:nfft-1)' / (nfft * sampleInterval);
    positiveFrequencies = 2:floor(nfft / 2);
    [~, peakIndex] = max(spectrum(positiveFrequencies));
    frequency0 = frequencies(positiveFrequencies(peakIndex));

    if ~isfinite(frequency0) || frequency0 <= 0
        error('Could not estimate an oscillation frequency for this recording.');
    end

    initialParams = [log(amplitude0), log(0.1), ...
        log(2 * pi * frequency0), 0, thetaEq0];
    options = optimset('Display', 'off', 'MaxFunEvals', 5000, ...
        'MaxIter', 3000, 'TolX', 1e-8, 'TolFun', 1e-10);
    objective = @(candidate) dampedFitError(candidate, t, theta);
    fittedParams = fminsearch(objective, initialParams, options);

    params = [exp(fittedParams(1)), exp(fittedParams(2)), ...
        exp(fittedParams(3)), fittedParams(4), fittedParams(5)];

    if any(~isfinite(params))
        error('The damped-oscillation fit returned non-finite values.');
    end
end

function errorValue = dampedFitError(candidate, t, theta)
    if any(~isfinite(candidate)) || any(abs(candidate(1:3)) > 50)
        errorValue = realmax;
        return;
    end

    params = [exp(candidate(1)), exp(candidate(2)), ...
        exp(candidate(3)), candidate(4), candidate(5)];
    prediction = dampedOscillation(params, t);
    if any(~isfinite(prediction))
        errorValue = realmax;
    else
        residual = prediction - theta;
        errorValue = sum(residual .^ 2);
    end
end

function theta = dampedOscillation(params, t)
    amplitude = params(1);
    alpha = params(2);
    omegaD = params(3);
    phase = params(4);
    thetaEq = params(5);
    theta = thetaEq + amplitude .* exp(-alpha .* t) .* ...
        cos(omegaD .* t + phase);
end
