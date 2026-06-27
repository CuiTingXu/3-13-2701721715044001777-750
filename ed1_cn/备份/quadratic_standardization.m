function [C, D, method_info] = quadratic_standardization(A, method)
    [m, n] = size(A);
    if m ~= n
        error('矩阵必须是方阵');
    end
    if norm(A - A.', 'fro') > 1e-10
        error('矩阵必须是实对称矩阵');
    end
    
    if nargin < 2
        method = 'orthogonal';
    end
    
    switch method
        case 'orthogonal'
            [Q, D] = orthogonal_diagonalization(A);
            C = Q;
            method_info = '正交变换法：使用正交矩阵进行对角化，保持几何性质';
        case 'completing'
            [P, D] = completing_square_method(A);
            C = P' \ eye(n);
            method_info = '配方法：通过配方将二次型化为标准形';
        case 'elementary'
            [P, D] = elementary_transformation_method(A);
            C = P' \ eye(n);
            method_info = '初等变换法：通过初等变换将二次型化为标准形';
        otherwise
            error('未知方法，请选择：orthogonal, completing, elementary');
    end
    
    eigenvalues = diag(D);
    positive_count = sum(eigenvalues > 1e-10);
    negative_count = sum(eigenvalues < -1e-10);
    zero_count = sum(abs(eigenvalues) <= 1e-10);
    
    method_info = [method_info, sprintf('\n惯性指数: 正=%d, 负=%d, 零=%d', ...
        positive_count, negative_count, zero_count)];
end
