set(0,'DefaultFigureVisible','off'); close all;
% ch02_b4.m  零输入响应的模态分解
A = [-1 2; 0 -3];  x0 = [1; 1];
[V, D] = eig(A);  c = V \ x0;
t = 0:0.02:4;
X = zeros(2, numel(t));  M1 = X;  M2 = X;
for k = 1:numel(t)
    X(:,k) = expm(A*t(k)) * x0;
    M1(:,k) = V(:,1) * c(1) * exp(D(1,1)*t(k));
    M2(:,k) = V(:,2) * c(2) * exp(D(2,2)*t(k));
end
fprintf('模态系数 c = [%.3f, %.3f]\n', c(1), c(2));
fprintf('分解误差 = %.2e\n', max(abs(X(:) - M1(:) - M2(:))));
f = figure('Visible','off','Position',[100 100 900 380]);
subplot(1,2,1);
plot(t, X(1,:), 'k', t, M1(1,:), 'b--', t, M2(1,:), 'r:', 'LineWidth', 1.5); grid on;
legend('x_1','模态1','模态2'); xlabel('t / s'); title('x_1 的模态分解');
subplot(1,2,2);
plot(t, X(2,:), 'k', t, M1(2,:), 'b--', t, M2(2,:), 'r:', 'LineWidth', 1.5); grid on;
legend('x_2','模态1','模态2'); xlabel('t / s'); title('x_2 的模态分解');
exportgraphics(f, fullfile('out','ch02_b4.png'), 'Resolution', 150);
