function TheoreticalAmplitude()
%Definitions
w = 4.378033;

f_0 = 0.016;

x = linspace(0 , 10, 1000);
figure('Color','w');
set(gca,'Color','w')
ax = gca;
ax.XColor = [0.2 0.2 0.2];
ax.YColor = [0.2 0.2 0.2];

hold on;
grid on;

h = gobjects(1, 9);
labels = strings(1, 9);

k = 1;
for z = 0.2:0.2:1.2
    y = ((f_0./((-x.^2+w.^2).^2+(2*z*w*x).^2).^0.5)./(f_0./((-0.^2+w.^2).^2+(2*z*w*0).^2).^0.5));

    h(k) = plot(x, y, 'LineWidth',1.5);
    labels(k) = sprintf('\\zeta = %.1f', z);
    k = k + 1;
end

lgd = legend(h(1:k-1), labels(1:k-1), 'Location', 'best');
lgd.Color = 'w';
lgd.EdgeColor = [0.2 0.2 0.2];
lgd.TextColor = [0.2 0.2 0.2];

xlabel("Frequency [Hz]");
ylabel("Amplitude [Rad]");
t=title('Theoretical Amplitude for Driven Oscillations');
t.Color = [0.2 0.2 0.2];
ylim([ 0 2.75]);
hold off;
end
