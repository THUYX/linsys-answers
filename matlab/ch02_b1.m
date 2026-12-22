% ch02_b1.m  直流电动机的状态空间模型与运动分析
Ra = 1; La = 0.01; Ce = 0.1; Cm = 0.1; J = 0.02; f = 0.002;
A = [-Ra/La, -Ce/La; Cm/J, -f/J];
B = [1/La; 0];
C = [0 1];  D = 0;
sys = ss(A, B, C, D);

[y, t] = step(sys, 0:0.002:2);
f = figure('Visible','off','Position',[100 100 760 420]);
plot(t, y, 'LineWidth', 1.5); grid on;
xlabel('t / s'); ylabel('\omega / (rad/s)'); title('电枢电压阶跃下的转速响应');
exportgraphics(f, fullfile('out', 'ch02_b1.png'), 'Resolution', 150);

ev = eig(A);
fprintf('特征值: %.4f, %.4f\n', real(ev(1)), real(ev(2)));
fprintf('时间常数: %.3f s, %.4f s\n', -1/real(ev(2)), -1/real(ev(1)));
fprintf('稳态转速 = %.4f rad/s\n', dcgain(sys));
fprintf('传递函数: '); disp(tf(sys));
