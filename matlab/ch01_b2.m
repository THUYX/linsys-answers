% ch01_b2.m  传递函数与状态空间描述的等价性
num = [2 3];  den = [1 3 2];
sys_tf = tf(num, den);
[A, B, C, D] = tf2ss(num, den);
sys_ss = ss(A, B, C, D);

[y_tf, t] = step(sys_tf, 0:0.01:6);
y_ss = step(sys_ss, t);

f = figure('Visible','off','Position',[100 100 760 420]);
plot(t, y_tf, 'b', t, y_ss, 'r--', 'LineWidth', 1.4); grid on;
legend('传递函数模型', '状态空间模型', 'Location', 'southeast');
xlabel('t / s'); ylabel('y(t)'); title('两种描述的阶跃响应完全重合');
exportgraphics(f, fullfile('out', 'ch01_b2.png'), 'Resolution', 150);

fprintf('状态维数 n = %d\n', size(A,1));
fprintf('阶跃响应最大偏差 = %.3e\n', max(abs(y_tf - y_ss)));
fprintf('极点误差 = %.3e\n', max(abs(sort(pole(sys_tf)) - sort(pole(sys_ss)))));
disp('A ='); disp(A);
