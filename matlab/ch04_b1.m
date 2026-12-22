% ch04_b1.m  能控性、能观测性与 PBH 判据的数值检验
A1 = [1 1; 0 2];  B1 = [1; 0];  C1 = [0 1];        % 不能控、不能观
A2 = [1 0; 0 2];  B2 = [1; 1];  C2 = [1 -1];       % 能控、能观
pair = {A1, B1, C1, '系统 1'; A2, B2, C2, '系统 2'};
for k = 1:2
    A = pair{k,1}; B = pair{k,2}; C = pair{k,3};
    fprintf('%s: rank(Qc)=%d, rank(Qo)=%d, n=%d\n', pair{k,4}, ...
        rank(ctrb(A,B)), rank(obsv(A,C)), size(A,1));
end
s = -5:0.02:5;
r1 = zeros(size(s)); r2 = zeros(size(s));
for k = 1:numel(s)
    r1(k) = rank([s(k)*eye(2)-A1, B1]);
    r2(k) = rank([s(k)*eye(2)-A2, B2]);
end
f = figure('Visible','off','Position',[100 100 760 380]);
plot(s, r1, 'b', s, r2, 'r--', 'LineWidth', 1.6); grid on;
ylim([0 2.4]); xlabel('s'); ylabel('rank([sI-A, B])');
title('PBH 判据：秩恒为 n 才能控');
legend('系统 1（不能控）', '系统 2（能控）', 'Location', 'southeast');
exportgraphics(f, fullfile('out', 'ch04_b1.png'), 'Resolution', 150);
