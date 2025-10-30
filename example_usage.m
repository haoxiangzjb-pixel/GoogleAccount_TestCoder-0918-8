% 示例：使用solve_linear_system函数求解线性方程组

% 示例1: 二元线性方程组
% 2x + y = 3
% x - y = 0
A1 = [2, 1; 1, -1];
b1 = [3; 0];
x1 = solve_linear_system(A1, b1);
fprintf('示例1解: x = %.2f, y = %.2f\n', x1(1), x1(2));

% 验证解
result1 = A1 * x1;
fprintf('验证: A*x = [%.2f; %.2f], b = [%.2f; %.2f]\n', result1(1), result1(2), b1(1), b1(2));

% 示例2: 三元线性方程组
% 3x + 2y + z = 10
% 2x - y + 3z = 5
% x + y + z = 6
A2 = [3, 2, 1; 2, -1, 3; 1, 1, 1];
b2 = [10; 5; 6];
x2 = solve_linear_system(A2, b2);
fprintf('\n示例2解: x = %.2f, y = %.2f, z = %.2f\n', x2(1), x2(2), x2(3));

% 验证解
result2 = A2 * x2;
fprintf('验证: A*x = [%.2f; %.2f; %.2f], b = [%.2f; %.2f; %.2f]\n', ...
    result2(1), result2(2), result2(3), b2(1), b2(2), b2(3));

% 示例3: 奇异矩阵（接近奇异的情况）
A3 = [1, 2; 2, 4.001];  % 接近奇异的矩阵
b3 = [3; 6];
x3 = solve_linear_system(A3, b3);
fprintf('\n示例3解 (接近奇异矩阵): x = %.2f, y = %.2f\n', x3(1), x3(2));