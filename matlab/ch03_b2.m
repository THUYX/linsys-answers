% ch03_b2.m  采样周期对离散化精度的影响
A = [0 1; -4 -1];  B = [0; 1];  C = [1 0];  D = 0;
sys = ss(A, B, C, D);
Ts = [0.1 0.5 1.5];
f = figure('Visible','off','Position',[100 100 900 320]);
for i = 1:3
    sysd = c2d(sys, Ts(i), 'zoh');
    [yd, td] = step(sysd, 0:Ts(i):8);
    subplot(1,3,i);
    [yc, tc] = step(sys, 0:0.01:8);
    plot(tc, yc, 'b', 'LineWidth', 1.2); hold on;
    stairs(td, yd, 'r--', 'LineWidth', 1.2); grid on;
    title(sprintf('T = %.1f s', Ts(i)));
    xlabel('t / s'); ylabel('y');
    if i == 1, legend('连续', 'ZOH 离散', 'Location', 'southeast'); end
end
exportgraphics(f, fullfile('out', 'ch03_b2.png'), 'Resolution', 150);
for i = 1:3
    sysd = c2d(sys, Ts(i), 'zoh');
    fprintf('T=%.1f: 离散极点 |z| = %.3f\n', Ts(i), max(abs(pole(sysd))));
end
