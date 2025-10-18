function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM Solves a linear system of equations Ax = b
% 
% Inputs:
%   A - coefficient matrix (n x n)
%   b - right-hand side vector (n x 1)
%
% Output:
%   solution - solution vector (n x 1) such that Ax = b

    % Check if A is square
    [m, n] = size(A);
    if m ~= n
        error('Matrix A must be square');
    end
    
    % Check if dimensions of A and b are compatible
    if length(b) ~= n
        error('Dimensions of A and b are incompatible');
    end
    
    % Check if matrix A is singular
    detA = det(A);
    if abs(detA) < eps
        warning('Matrix A is singular or nearly singular');
        solution = A \ b;  % Use MATLAB's backslash operator which handles singular systems
    else
        % Solve the system using MATLAB's backslash operator (more numerically stable than inv(A)*b)
        solution = A \ b;
    end
end