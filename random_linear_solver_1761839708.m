function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('系数矩阵A的行数必须与向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵
    if m ~= n
        warning('系数矩阵不是方阵，使用最小二乘解');
        x = A \ b;  % 使用最小二乘法求解
    else
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('系数矩阵接近奇异，解可能不准确');
            x = A \ b;
        else
            % 使用高斯消元法求解
            x = A \ b;
        end
    end
end

% 示例用法
function demo()
    % 示例1: 三元线性方程组
    % 2x + 3y + z = 1
    % x - y + 2z = 4
    % 3x + y - z = 2
    A = [2, 3, 1;
         1, -1, 2;
         3, 1, -1];
    b = [1; 4; 2];
    
    fprintf('求解线性方程组:\n');
    disp('系数矩阵 A:');
    disp(A);
    disp('常数向量 b:');
    disp(b);
    
    x = solve_linear_system(A, b);
    fprintf('解向量 x:\n');
    disp(x);
    
    % 验证解
    fprintf('验证 Ax = b:\n');
    disp(A * x);
    fprintf('误差: %e\n', norm(A * x - b));
end