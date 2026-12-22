% ch06_b1.m  极点配置：不同期望极点的响应与控制量
A = [0 1; -2 -3];  B = [0; 1];  C = [1 0];  D = 0;
poles = {-[4 5]; -[2 3]; -[8 10]};
f = figure('Visible','off','Position',[100 100 900 620]);
for i = 1:3
    K = place(A, B, poles{i});
    sys_cl = ss(A - B*K, B, C, D);
    [y, t] = step(sys_cl, 0:0.01:5);
    u = -K * [y'; zeros(size(y'))];
    subplot(3,1,i);
    yyaxis left; plot(t, y, 'LineWidth', 1.4); ylabel('y');
    yyaxis right; plot(t(1:end-1), u(1:end-1), '--', 'LineWidth', 1.2); ylabel('u');
    grid on; title(sprintf('极点 %g, %g', poles{i}(1), poles{i}(2)));
    if i == 3, xlabel('t / s'); end
end
exportgraphics(f, fullfile('out', 'ch06_b1.png'), 'Resolution', 150);
for i = 1:3
    K = place(A, B, poles{i});
    fprintf('poles=[%g %g]: K=[%.2f %.2f], max|u|=%.2f\n', ...
        poles{i}(1), poles{i}(2), K(1), K(2), max(abs(K)));
end
