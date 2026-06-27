function [Q, D, eigenvalues] = orthogonal_diagonalization(A)
    [m, n] = size(A);
    if m ~= n
        error('矩阵必须是方阵');
    end
    if norm(A - A.', 'fro') > 1e-10
        error('矩阵必须是实对称矩阵');
    end
    
    [V, D] = eig(A);
    eigenvalues = diag(D);
    
    [~, idx] = sort(eigenvalues, 'descend');
    eigenvalues = eigenvalues(idx);
    V = V(:, idx);
    
    Q = V;
    D = diag(eigenvalues);
    
    for i = 1:n
        Q(:, i) = Q(:, i) / norm(Q(:, i));
    end
end
