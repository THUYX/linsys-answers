% ch04_b2.m  结构分解：能控子空间与不能控模态
A = [1 0 0; 0 2 0; 0 0 3];
B = [1; 1; 0];
C = [1 0 1];
[Ab, Bb, Cb, T, k] = ctrbf(A, B, C);
fprintf('能控子空间维数 = %d（k = %s）\n', sum(k), mat2str(k));
fprintf('分解后 B 的列：\n'); disp(Bb);
f = figure('Visible','off','Position',[100 100 900 380]);
subplot(1,2,1);
imagesc(abs(Ab)); colorbar; title('分解后的 A 矩阵（模）');
xlabel('列'); ylabel('行');
subplot(1,2,2);
bar(diag(Ab)); grid on; title('对角元（模态）');
xlabel('状态序号'); ylabel('特征值');
exportgraphics(f, fullfile('out', 'ch04_b2.png'), 'Resolution', 150);
sys = ss(A, B, C, 0);
fprintf('传递函数: '); disp(tf(sys));
