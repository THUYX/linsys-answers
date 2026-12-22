set(0,'DefaultFigureVisible','off'); close all;
% ch01_b3.m  线性性与时不变性的数值检验
t = 0:0.01:4;
u1 = sin(t);  u2 = 0.5*cos(2*t);
k = 50;
u1d = [zeros(1,k) u1(1:end-k)];
S = {@(u) 2*u, @(u) u.*sin(3*t), @(u) u.^2, @(u) tanh(u)};
names = {'y=2u','y=u sin3t','y=u^2','y=tanh(u)'};
Es = zeros(1,4);  Et = zeros(1,4);
for i = 1:4
    H = S{i};
    Es(i) = max(abs(H(u1+u2) - H(u1) - H(u2)));
    y = H(u1);
    Et(i) = max(abs(H(u1d) - [zeros(1,k) y(1:end-k)]));
end
for i = 1:4
    fprintf('%s: 叠加误差=%.3e  时移误差=%.3e\n', names{i}, Es(i), Et(i));
end
f = figure('Visible','off','Position',[100 100 900 380]);
subplot(1,2,1); bar(Es+1e-16); set(gca,'YScale','log'); grid on;
set(gca,'XTickLabel',{'2u','u sin3t','u^2','tanh'}); title('叠加误差');
subplot(1,2,2); bar(Et+1e-16); set(gca,'YScale','log'); grid on;
set(gca,'XTickLabel',{'2u','u sin3t','u^2','tanh'}); title('时不变性误差');
exportgraphics(f, fullfile('out','ch01_b3.png'), 'Resolution', 150);
