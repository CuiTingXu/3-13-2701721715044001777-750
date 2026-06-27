function [P, D, steps] = completing_square_method(A)
    [m, n] = size(A);
    if m ~= n
        error('矩阵必须是方阵');
    end
    if norm(A - A.', 'fro') > 1e-10
        error('矩阵必须是实对称矩阵');
    end
    
    D = eye(n);
    P = eye(n);
    steps = {};
    step_count = 0;
    
    tol = 1e-10;
    for k = 1:n
        if abs(A(k, k)) <= tol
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
                if isempty(j)
                    continue;
                end
                j = j + k;
                T = [1 1; 1 -1];
                A([k j], :) = T' * A([k j], :);
                A(:, [k j]) = A(:, [k j]) * T;
                P(:, [k j]) = P(:, [k j]) * T;
                step_count = step_count + 1;
                steps{step_count} = sprintf('步骤%d: 对(%d,%d)进行2x2合同变换制造主元', step_count, k, j);
            end
        end
        
        % 重新判断主元是否可用
        if abs(A(k, k)) <= tol
            continue;
        end

        step_count = step_count + 1;
        steps{step_count} = sprintf('步骤%d: 对第%d行第%d列进行配方法', step_count, k, k);

        for j = k+1:n
            if abs(A(k, j)) > tol
                factor = A(k, j) / A(k, k);
                % 右乘列变换并同步左乘行变换，保持对称
                A(:, j) = A(:, j) - factor * A(:, k);
                A(j, :) = A(j, :) - factor * A(k, :);
                % 累积列变换矩阵
                P(:, j) = P(:, j) - factor * P(:, k);
                
                step_count = step_count + 1;
                steps{step_count} = sprintf('  消去A(%d,%d): 系数=%.6f', k, j, factor);
            end
        end
    end
    
    D = diag(diag(A));
end
