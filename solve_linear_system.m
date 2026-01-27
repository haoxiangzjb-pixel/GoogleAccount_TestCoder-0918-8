function x = solve_linear_system(A, b)
% solve_linear_system 求解线性方程组 Ax = b
%
% 输入:
%   A - 系数矩阵 (n×n)
%   b - 常数向量 (n×1)
%
% 输出:
%   x - 解向量 (n×1)
%
% 示例:
%   A = [2 1; 1 3];
%   b = [8; 13];
%   x = solve_linear_system(A, b);

[n, m] = size(A);

% 检查输入参数
if n ~= m
    error('系数矩阵A必须是方阵');
end

if length(b) ~= n
    error('常数向量b的长度必须与A的行数相同');
end

% 使用MATLAB内置的反斜杠运算符求解
x = A \ b;

% 验证结果（可选）
residual = norm(A * x - b);
fprintf('残差: %.2e\n', residual);

if residual > 1e-10
    warning('解的精度可能较低，残差较大');
end

end
