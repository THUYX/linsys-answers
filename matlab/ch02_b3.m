set(0,'DefaultFigureVisible','off'); close all;
% ch02_b3.m  相似变换下特征多项式、传递函数与输出不变
A = [0 1; -2 -3];  B = [0; 1];  C = [1 0];  D = 0;
T = [1 1; 1 -1];
A2 = T \ A * T;  B2 = T \ B;  C2 = C * T;
fprintf('特征多项式差 = %.2e\n', norm(poly(A) - poly(A2)));
fprintf('传递函数系数差 = %.2e\n', norm(ss2tf(A,B,C,D) - ss2tf(A2,B2,C2,D)));
t = 0:0.01:5;  u = ones(size(t));  x0 = [1; 0];
[y1, ~, x1] = lsim(ss(A,B,C,D), u, t, x0);
[y2, ~, x2] = lsim(ss(A2,B2,C2,D), u, t, T \ x0);
fprintf('输出最大偏差 = %.2e\n', max(abs(y1 - y2)));
f = figure('Visible','off','Position',[100 100 900 380]);
subplot(1,2,1);
plot(t, x1(:,1), 'b', t, x1(:,2), 'r--', 'LineWidth', 1.4); grid on;
legend('x_1','x_2'); xlabel('t / s'); title('原坐标下的状态');
subplot(1,2,2);
plot(t, x2(:,1), 'b', t, x2(:,2), 'r--', 'LineWidth', 1.4); grid on;
legend('x_1','x_2'); xlabel('t / s'); title('变换坐标下的状态');
exportgraphics(f, fullfile('out','ch02_b3.png'), 'Resolution', 150);
