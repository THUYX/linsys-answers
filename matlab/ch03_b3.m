set(0,'DefaultFigureVisible','off'); close all;
% ch03_b3.m  解析（lsim）与数值（ode45）求解的对比
A = [0 1; -2 -3];  B = [0; 1];  C = [1 0];  x0 = [1; -1];
sys = ss(A, B, C, 0);
f = @(t, x) A*x + B*sin(t);
[t, x] = ode45(f, 0:0.01:5, x0, odeset('RelTol',1e-9,'AbsTol',1e-11));
[~, ~, xn] = lsim(sys, sin(t), t, x0);
fprintf('两状态最大偏差 = %.3e\n', max(abs(x(:) - xn(:))));
f = figure('Visible','off','Position',[100 100 760 500]);
subplot(2,1,1);
plot(t, x(:,1), 'b', t, xn(:,1), 'r--', 'LineWidth', 1.4); grid on;
legend('ode45','lsim'); xlabel('t / s'); ylabel('x_1(t)');
subplot(2,1,2);
semilogy(t, abs(x(:,1) - xn(:,1)) + eps); grid on;
xlabel('t / s'); ylabel('偏差');
exportgraphics(f, fullfile('out','ch03_b3.png'), 'Resolution', 150);
