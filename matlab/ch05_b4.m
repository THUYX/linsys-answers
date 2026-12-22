set(0,'DefaultFigureVisible','off'); close all;
% ch05_b4.m  李雅普诺夫函数沿轨迹的单调下降
A = [-1 2; 0 -3];  Q = eye(2);  P = lyap(A', Q);
fprintf('A''P + PA 的最大特征值 = %.3e\n', max(eig(A'*P + P*A)));
rng(0);
f = figure('Visible','off','Position',[100 100 760 420]);
hold on;
for i = 1:8
    x0 = 2*(rand(2,1) - 0.5);
    [t, x] = ode45(@(tt,xx) A*xx, [0 3], x0);
    V = sum((x*P).*x, 2);
    semilogy(t, V, 'LineWidth', 1.1);
end
grid on; xlabel('t / s'); ylabel('V(x(t))');
title('李雅普诺夫函数沿 8 条轨迹的下降');
exportgraphics(f, fullfile('out','ch05_b4.png'), 'Resolution', 150);
