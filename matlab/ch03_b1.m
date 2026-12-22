% ch03_b1.m  矩阵指数三种算法的精度对比
A = [-1 2; 0 -3];
t = 0:0.05:5;
err_series = zeros(size(t));
err_eig    = zeros(size(t));
[V, D] = eig(A);
for k = 1:numel(t)
    E = expm(A*t(k));
    S = eye(2); term = eye(2);
    for n = 1:30
        term = term * A * t(k) / n;
        S = S + term;
    end
    err_series(k) = norm(S - E);
    E2 = V * diag(exp(diag(D)*t(k))) * inv(V);
    err_eig(k) = norm(E2 - E);
end
f = figure('Visible','off','Position',[100 100 760 420]);
semilogy(t, err_series + eps, 'b', t, err_eig + eps, 'r--', 'LineWidth', 1.5); grid on;
legend('级数法（30 项）', '特征结构法', 'Location', 'southeast');
xlabel('t / s'); ylabel('与 expm 的偏差'); title('矩阵指数不同算法的数值误差');
exportgraphics(f, fullfile('out', 'ch03_b1.png'), 'Resolution', 150);
fprintf('级数法最大误差 = %.3e\n', max(err_series));
fprintf('特征结构法最大误差 = %.3e\n', max(err_eig));
