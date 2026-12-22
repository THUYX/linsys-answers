% ch05_b1.m  李亚普诺夫方程与衰减界
A = [-1 2 0; 0 -2 1; 0 0 -3];
Q = eye(3);
P = lyap(A', Q);
alpha = min(eig(Q)) / (2*max(eig(P)));
t = 0:0.02:6;
nE = zeros(size(t));
for k = 1:numel(t)
    nE(k) = norm(expm(A*t(k)));
end
bound = sqrt(cond(P)) * exp(-alpha*t);
f = figure('Visible','off','Position',[100 100 760 420]);
semilogy(t, nE, 'b', t, bound, 'r--', 'LineWidth', 1.5); grid on;
legend('||exp(At)||', 'sqrt(cond(P)) e^{-\alpha t}', 'Location', 'northeast');
xlabel('t / s'); ylabel('幅值'); title('状态转移矩阵的衰减与李亚普诺夫界');
exportgraphics(f, fullfile('out', 'ch05_b1.png'), 'Resolution', 150);
fprintf('alpha = %.4f\n', alpha);
fprintf('cond(P) = %.1f, sqrt(cond(P)) = %.2f\n', cond(P), sqrt(cond(P)));
fprintf('max ||exp(At)|| = %.3f\n', max(nE));
