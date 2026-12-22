% ch06_b2.m  全维状态观测器与分离原理
A = [0 1; -2 -3];  B = [0; 1];  C = [1 0];
K = place(A, B, [-4 -5]);
L = place(A', C', [-8 -9])';
Aobs = A - L*C;
x0 = [1; -1];
sys_open = ss(A, B, C, 0);
t = 0:0.01:4;
u = zeros(size(t));
[y_true, ~, x_true] = lsim(sys_open, u, t, x0);
xhat = zeros(2, numel(t));
xhat(:,1) = [0; 0];
for k = 2:numel(t)
    dx = Aobs*xhat(:,k-1) + L*y_true(k-1);
    xhat(:,k) = xhat(:,k-1) + dx*(t(k) - t(k-1));
end
f = figure('Visible','off','Position',[100 100 900 380]);
subplot(1,2,1);
plot(t, x_true(:,1)', 'b', t, xhat(1,:), 'r--', 'LineWidth', 1.4); grid on;
legend('x_1', '估计值'); xlabel('t / s'); title('状态 x_1 与其估计');
subplot(1,2,2);
e = x_true' - xhat;
semilogy(t, vecnorm(e), 'k', 'LineWidth', 1.5); grid on;
xlabel('t / s'); title('估计误差范数');
exportgraphics(f, fullfile('out', 'ch06_b2.png'), 'Resolution', 150);
fprintf('观测器极点: '); disp(eig(Aobs)');
fprintf('K = [%.2f %.2f], L = [%.2f %.2f]\n', K(1), K(2), L(1), L(2));
fprintf('闭环极点: '); disp(sort([eig(A-B*K); eig(A-L*C)])');
