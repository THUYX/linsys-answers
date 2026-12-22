% ch02_b2.m  坐标变换下特征多项式与传递函数的不变性
A = [0 1; -2 -3];  B = [0; 1];  C = [1 0];  D = 0;
T = [1 1; 1 -1];                      % 任取非奇异变换阵
A2 = T \ A * T;  B2 = T \ B;  C2 = C * T;

p1 = poly(A);  p2 = poly(A2);
sys1 = ss(A, B, C, D);
sys2 = ss(A2, B2, C2, D);
[y1, t] = step(sys1);  y2 = step(sys2, t);

f = figure('Visible','off','Position',[100 100 760 420]);
plot(t, y1, 'b', t, y2, 'r--', 'LineWidth', 1.5); grid on;
legend('原坐标', '变换后坐标', 'Location', 'southeast');
xlabel('t / s'); ylabel('y(t)'); title('坐标变换不改变输入输出行为');
exportgraphics(f, fullfile('out', 'ch02_b2.png'), 'Resolution', 150);

fprintf('原特征多项式: '); disp(p1);
fprintf('变后特征多项式: '); disp(p2);
fprintf('系数最大偏差 = %.3e\n', max(abs(p1 - p2)));
fprintf('阶跃响应最大偏差 = %.3e\n', max(abs(y1 - y2)));
