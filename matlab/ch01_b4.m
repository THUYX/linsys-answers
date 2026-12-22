set(0,'DefaultFigureVisible','off'); close all;
% ch01_b4.m  用卷积积分验证脉冲响应
sys = tf(1, [1 2]);
t = 0:0.005:6;
h = impulse(sys, t);
u = sin(t);
y1 = lsim(sys, u, t);
dt = t(2) - t(1);
y2 = conv(u, h) * dt;  y2 = y2(1:numel(t));
fprintf('最大偏差 = %.3e\n', max(abs(y1 - y2)));
f = figure('Visible','off','Position',[100 100 760 500]);
subplot(2,1,1);
plot(t, y1, 'b', t, y2, 'r--', 'LineWidth', 1.4); grid on;
legend('lsim 响应', '卷积积分'); xlabel('t / s'); ylabel('y(t)');
subplot(2,1,2);
semilogy(t, abs(y1 - y2) + eps); grid on;
xlabel('t / s'); ylabel('偏差');
exportgraphics(f, fullfile('out','ch01_b4.png'), 'Resolution', 150);
