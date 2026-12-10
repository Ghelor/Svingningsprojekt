function TheoreticalPhaseangle()
w = 4.378033;
x = linspace(-4.37, 4.37, 1000);

figure;
figure('Color','w');
set(gca,'Color','w')
ax = gca;
ax.XColor = [0.2 0.2 0.2];
ax.YColor = [0.2 0.2 0.2];


hold on;
grid on;



h = gobjects(1, 8);
labels = strings(1, 8);

k = 1;
for z = 0.2:0.2:1.2
    theta = atan((2*z*w*x) ./ (-x.^2 + w.^2))+pi;
    h(k) = plot(x, theta, 'LineWidth', 1.5);
    labels(k) = sprintf('\\zeta = %.1f', z);
    k = k + 1;
end

legend(h(1:k-1), labels(1:k-1), 'Location', 'best');
lgd = legend(h(1:k-1), labels(1:k-1), 'Location', 'best');
lgd.Color = 'w';
lgd.EdgeColor = [0.2 0.2 0.2];
lgd.TextColor = [0.2 0.2 0.2];

xlabel('Frequency [Hz]');
ylabel('\phi [rad]','Interpreter','tex')
t = title('Theoretical Phase Angle with alternating damping');
t.Color = [0.2 0.2 0.2];
ylim([1.5 4.75]);
hold off;
end