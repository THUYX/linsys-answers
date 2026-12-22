set(0,'DefaultFigureVisible','off'); close all;
% ch06_b4.m  静态输出反馈的稳定范围
A = [0 1; -2 -3];  B = [0; 1];  C = [1 0];
k = linspace(-5, 30, 400);
re = zeros(size(k));  im = zeros(size(k));
for i = 1:numel(k)
    ev = eig(A - B*k(i)*C);
    re(i) = max(real(ev));
    im(i) = max(abs(imag(ev)));
end
idx = find(re < 0);
fprintf('解析稳定条件: 2+k > 0，即 k > -2\n');
fprintf('稳定增益区间: [%.2f, %.2f]\n', min(k(idx)), max(k(idx)));
f = figure('Visible','off','Position',[100 100 760 500]);
subplot(2,1,1);
plot(k, re, 'LineWidth', 1.6); yline(0, 'k--'); grid on;
xlabel('k'); ylabel('max Re'); title('闭环极点最大实部');
subplot(2,1,2);
plot(k, im, 'LineWidth', 1.6); grid on;
xlabel('k'); ylabel('max |Im|'); title('闭环极点最大虚部');
exportgraphics(f, fullfile('out','ch06_b4.png'), 'Resolution', 150);
