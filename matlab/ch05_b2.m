% ch05_b2.m  二阶离散系统的稳定域
a1 = linspace(-3, 3, 400);
a0 = linspace(-3, 3, 400);
[A1, A0] = meshgrid(a1, a0);
stable = abs(A0) < 1 & (1 + A1 + A0 > 0) & (1 - A1 + A0 > 0);
f = figure('Visible','off','Position',[100 100 620 520]);
imagesc(a1, a0, stable); axis xy; hold on;
plot(a1, -1 - a1, 'r', a1, a1 - 1, 'r', 'LineWidth', 1.4);
xlabel('a_1'); ylabel('a_0');
title('二阶离散系统 z^2+a_1 z+a_0 的稳定域');
colormap([0.95 0.95 0.95; 0.6 0.8 1]);
exportgraphics(f, fullfile('out', 'ch05_b2.png'), 'Resolution', 150);

cnt = 0; tot = 0;
for k = 1:2000
    a = -2 + 4*rand(1,2);
    tot = tot + 1;
    if abs(a(2)) < 1 && 1 + a(1) + a(2) > 0 && 1 - a(1) + a(2) > 0
        cnt = cnt + 1;
    end
end
fprintf('随机采样落在稳定域内的比例 = %.3f\n', cnt/tot);
