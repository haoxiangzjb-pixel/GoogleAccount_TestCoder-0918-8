function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 解向量
%   info - 解的信息结构体，包含解的状态

    % 初始化信息结构体
    info.status = 'unknown';
    info.condition_number = cond(A);
    info.rank = rank(A);
    
    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵
    if m ~= n
        warning('系数矩阵不是方阵，使用最小二乘法求解');
        x = A \ b;
        info.method = 'least_squares';
        info.status = 'computed';
        return;
    end
    
    % 检查矩阵是否奇异或接近奇异
    if info.condition_number > 1e12
        info.status = 'ill_conditioned';
        info.warning = '系数矩阵条件数很大，解可能不准确';
        x = A \ b;  % 仍尝试求解
        info.method = 'backslash';
        return;
    elseif det(A) == 0
        info.status = 'singular';
        info.error = '系数矩阵奇异，方程组无唯一解';
        x = [];
        return;
    end
    
    % 使用高斯消元法（MATLAB的反斜杠运算符）
    x = A \ b;
    info.method = 'gaussian_elimination';
    info.status = 'success';
    
    % 验证解的正确性
    residual = norm(A * x - b);
    info.residual = residual;
    
    if residual < 1e-10
        info.accuracy = 'high';
    elseif residual < 1e-6
        info.accuracy = 'medium';
    else
        info.accuracy = 'low';
        info.warning = '解的精度较低，可能存在数值误差';
    end
end

% 示例用法
function example_usage()
    fprintf('=== 线性方程组求解示例 ===\n');
    
    % 示例1: 三元线性方程组
    % 2x + 3y + z = 7
    % x + 2y + 4z = 9
    % 3x + y + 2z = 8
    A1 = [2, 3, 1;
          1, 2, 4;
          3, 1, 2];
    b1 = [7; 9; 8];
    
    [x1, info1] = solve_linear_system(A1, b1);
    fprintf('\n示例1 - 三元线性方程组:\n');
    fprintf('A = \n');
    disp(A1);
    fprintf('b = \n');
    disp(b1);
    fprintf('解 x = \n');
    disp(x1);
    fprintf('解的状态: %s\n', info1.status);
    fprintf('方法: %s\n', info1.method);
    fprintf('残差: %e\n', info1.residual);
    
    % 示例2: 二元线性方程组
    % 3x + 2y = 7
    % x + 4y = 6
    A2 = [3, 2;
          1, 4];
    b2 = [7; 6];
    
    [x2, info2] = solve_linear_system(A2, b2);
    fprintf('\n示例2 - 二元线性方程组:\n');
    fprintf('A = \n');
    disp(A2);
    fprintf('b = \n');
    disp(b2);
    fprintf('解 x = \n');
    disp(x2);
    fprintf('解的状态: %s\n', info2.status);
    fprintf('方法: %s\n', info2.method);
    fprintf('残差: %e\n', info2.residual);
end