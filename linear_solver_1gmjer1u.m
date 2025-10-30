function x = linear_solver_1gmjer1u(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m == n
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('系数矩阵接近奇异，解可能不准确');
            x = A \ b;  % 使用MATLAB的左除运算符求解
        else
            x = A \ b;  % 使用MATLAB的左除运算符求解
        end
    elseif m > n
        % 超定系统，求最小二乘解
        fprintf('系统为超定方程组，求最小二乘解\n');
        x = A \ b;
    else
        % 欠定系统，求最小范数解
        fprintf('系统为欠定方程组，求最小范数解\n');
        x = A \ b;
    end
    
    % 验证解的正确性
    residual = norm(A * x - b);
    fprintf('解的残差: %e\n', residual);
end