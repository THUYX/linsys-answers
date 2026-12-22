set(0,'DefaultFigureVisible','off'); close all;
% ch03_b4.m  零输入响应与零初态响应的叠加验证
A = [-1 2; 0 -3];  B = [0; 1];  C = [1 0];  x0 = [1; -1];
sys = ss(A, B, C, 0);
t = 0:0.01:5;  u = sin(t);
Xzi = zeros(2, numel(t));
for k = 1:numel(t)
    Xzi(:,k) = expm(A*t(k)) * x0;
end
[~, ~, Xzs] = lsim(sys, u, t);
[~, ~, Xtot] = lsim(sys, u, t, x0);
fprintf('叠加误差 = %.3e\n', max(max(abs(Xzi' + Xzs - Xtot))));
f = figure('Visible','off','Position',[100 100 760 500]);
subplot(2,1,1);
plot(t, Xtot(:,1), 'k', t, Xzi(1,:), 'b--', t, Xzs(:,1), 'r:', 'LineWidth', 1.4); grid on;
legend('完全响应','零输入','零初态'); xlabel('t / s'); ylabel('x_1(t)');
subplot(2,1,2);
semilogy(t, abs(Xzi(1,:) + Xzs(:,1)' - Xtot(:,1)') + eps); grid on;
xlabel('t / s'); ylabel('误差');
exportgraphics(f, fullfile('out','ch03_b4.png'), 'Resolution', 150);
