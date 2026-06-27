function [P, D, steps] = elementary_transformation_method(A)
    [m, n] = size(A);
    if m ~= n
        error('矩阵必须是方阵');
    end
    if norm(A - A.', 'fro') > 1e-10
        error('矩阵必须是实对称矩阵');
    end
    
    P = eye(n);
    steps = {};
    step_count = 0;
    
    tol = 1e-10;
    for k = 1:n
        if abs(A(k, k)) < tol
            diag_vals = diag(A(k:n, k:n));
            row = find(abs(diag_vals) > tol, 1);
            if ~isempty(row)
                row = row + k - 1;
                step_count = step_count + 1;
                steps{step_count} = sprintf('步骤%d: 交换第%d行和第%d行', step_count, k, row);
                A([k, row], :) = A([row, k], :);
                A(:, [k, row]) = A(:, [row, k]);
                % P 累积列变换，交换列
                P(:, [k, row]) = P(:, [row, k]);
            else
                % 对角全为0但存在非零非对角元时，用2x2合同变换制造主元
                j = find(abs(A(k, k+1:n)) > tol, 1);
                if ~isempty(j)
                    j = j + k;
                    T = [1 1; 1 -1];
                    A([k j], :) = T' * A([k j], :);
                    A(:, [k j]) = A(:, [k j]) * T;
                    P(:, [k j]) = P(:, [k j]) * T;
                    step_count = step_count + 1;
                    steps{step_count} = sprintf('步骤%d: 对(%d,%d)进行2x2合同变换制造主元', step_count, k, j);
                else
                    continue;
                end
            end
        end
        
        if abs(A(k, k)) > tol
            for i = k+1:n
                if abs(A(i, k)) > tol
                    factor = A(i, k) / A(k, k);

                    % 右乘列变换并同步左乘行变换，保持对称
                    A(:, i) = A(:, i) - factor * A(:, k);
                    A(i, :) = A(i, :) - factor * A(k, :);
                    % 累积列变换矩阵
                    P(:, i) = P(:, i) - factor * P(:, k);
                    
                    step_count = step_count + 1;
                    steps{step_count} = sprintf('  行列变换: i=%d, 系数=%.6f', i, factor);
                end
            end
        end
    end
    D = diag(diag(A));
end
