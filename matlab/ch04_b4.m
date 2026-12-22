set(0,'DefaultFigureVisible','off'); close all;
% ch04_b4.m  采样周期对能控性的影响
A = [0 1; -4 0];  B = [0; 1];  C = [1 0];
Ts = linspace(0.5, 2.5, 400);
D = zeros(size(Ts));
for k = 1:numel(Ts)
    sysd = c2d(ss(A,B,C,0), Ts(k), 'zoh');
    Q = ctrb(sysd.A, sysd.B);
    D(k) = abs(det(Q));
end
[mn, idx] = min(D);
fprintf('最小 |det Q_c| = %.3e（T = %.3f s）\n', mn, Ts(idx));
fprintf('pi/2 = %.3f\n', pi/2);
f = figure('Visible','off','Position',[100 100 760 420]);
semilogy(Ts, D, 'LineWidth', 1.8); hold on;
semilogy(Ts(idx), D(idx), 'ro', 'MarkerSize', 9, 'MarkerFaceColor', 'r');
grid on; xlabel('T / s'); ylabel('|det Q_c|');
title('采样周期与能控性');
exportgraphics(f, fullfile('out','ch04_b4.png'), 'Resolution', 150);
