function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('矩阵不是方阵，可能有无穷多解或无解');
    end
    
    % 检查矩阵的行列式（对于方阵）
    if m == n
        detA = det(A);
        if abs(detA) < eps
            warning('矩阵接近奇异，可能无唯一解');
        end
    end
    
    % 求解线性方程组
    try
        solution = A \ b;  % 使用MATLAB的左除运算符求解
    catch ME
        error('求解过程中发生错误: %s', ME.message);
    end
    
    % 验证解的正确性
    residual = A * solution - b;
    if norm(residual) > 1e-10
        warning('解的精度可能不高，残差范数为: %f', norm(residual));
    end
end

% 示例用法
function demo()
    % 示例1: 三元线性方程组
    % 2x + y - z = 7
    % x - y + 2z = 5
    % 3x + 2y + z = 15
    A = [2, 1, -1;
         1, -1, 2;
         3, 2, 1];
    b = [7; 5; 15];
    
    fprintf('示例1 - 三元线性方程组:\n');
    disp('系数矩阵 A:');
    disp(A);
    disp('常数向量 b:');
    disp(b);
    
    x = solve_linear_system(A, b);
    fprintf('解为:\n');
    disp(x);
    
    % 示例2: 二元线性方程组
    % 3x + 2y = 7
    % x - y = 1
    A2 = [3, 2;
          1, -1];
    b2 = [7; 1];
    
    fprintf('\n示例2 - 二元线性方程组:\n');
    disp('系数矩阵 A:');
    disp(A2);
    disp('常数向量 b:');
    disp(b2);
    
    x2 = solve_linear_system(A2, b2);
    fprintf('解为:\n');
    disp(x2);
end