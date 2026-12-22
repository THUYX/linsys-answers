% ch01_b1.m  线性系统与非线性系统的叠加性数值检验
t  = 0:0.01:5;
u1 = sin(t);
u2 = exp(-0.5*t);
H  = @(u) u.*sin(3*t);      % 线性时变系统
N  = @(u) u.^2;             % 非线性系统
y_sum = H(u1 + u2);  y_add = H(u1) + H(u2);
z_sum = N(u1 + u2);  z_add = N(u1) + N(u2);

f = figure('Visible','off','Position',[100 100 900 380]);
subplot(1,2,1);
plot(t, y_sum, 'b', t, y_add, 'r--', 'LineWidth', 1.4); grid on;
legend('H(u_1+u_2)', 'H(u_1)+H(u_2)', 'Location', 'best');
xlabel('t / s'); title('线性系统：叠加原理成立');
subplot(1,2,2);
plot(t, z_sum, 'b', t, z_add, 'r--', 'LineWidth', 1.4); grid on;
legend('N(u_1+u_2)', 'N(u_1)+N(u_2)', 'Location', 'best');
xlabel('t / s'); title('非线性系统：叠加原理不成立');
exportgraphics(f, fullfile('out', 'ch01_b1.png'), 'Resolution', 150);

fprintf('线性系统叠加误差 = %.3e\n', max(abs(y_sum - y_add)));
fprintf('非线性系统叠加误差 = %.3e\n', max(abs(z_sum - z_add)));
