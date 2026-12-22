set(0,'DefaultFigureVisible','off'); close all;
% ch04_b3.m  能控性矩阵条件数随参数的变化
A = [1 1; 0 2];
e = linspace(0.01, 2, 300);
c = zeros(size(e));
for k = 1:numel(e)
    B = [1; e(k)];
    c(k) = cond(ctrb(A, B));
end
[mx, idx] = max(c);
fprintf('最大条件数 %.2e（epsilon = %.3f）\n', mx, e(idx));
for ep = [0.5 1]
    B = [1; ep];
    r1 = rank([eye(2)-A, B]);
    r2 = rank([2*eye(2)-A, B]);
    fprintf('epsilon=%.1f: PBH rank(s=1)=%d, rank(s=2)=%d\n', ep, r1, r2);
end
f = figure('Visible','off','Position',[100 100 760 420]);
semilogy(e, c, 'LineWidth', 1.8); grid on;
xlabel('\epsilon'); ylabel('cond Q_c');
title('能控性矩阵条件数随参数变化');
exportgraphics(f, fullfile('out','ch04_b3.png'), 'Resolution', 150);
