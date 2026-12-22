set(0,'DefaultFigureVisible','off'); close all;
% ch05_b3.m  三阶系统的稳定域（劳斯判据）
a0 = 1;
a1 = linspace(-1, 4, 400);  a2 = linspace(-1, 4, 400);
[A1, A2] = meshgrid(a1, a2);
S = (A1 > 0) & (A2 > 0) & (A1.*A2 > a0);
f = figure('Visible','off','Position',[100 100 760 500]);
contourf(a1, a2, double(S), [0.5 1.5]); hold on;
ap = a1(a1 > 0);
plot(ap, a0./ap, 'r', 'LineWidth', 1.6);
xlim([-1 4]); ylim([-1 4]); xlabel('a_1'); ylabel('a_2');
title('s^3 + a_2 s^2 + a_1 s + 1 的稳定域');
r = roots([1 3 2 1]);
for k = 1:numel(r)
    fprintf('a1=2,a2=3 的根 %d: %.3f %+.3fj\n', k, real(r(k)), imag(r(k)));
end
exportgraphics(f, fullfile('out','ch05_b3.png'), 'Resolution', 150);
