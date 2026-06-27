function results = precision_comparison(test_cases)
    if nargin < 1
        test_cases = generate_test_cases();
    end

    methods = {'orthogonal', 'completing', 'elementary'};
    method_names = {'正交变换法', '配方法', '初等变换法'};

    results = struct();
    results.test_cases = test_cases;
    results.num_cases = length(test_cases);

    for i = 1:length(methods)
        results.(methods{i}).reconstruction_errors = zeros(length(test_cases), 1);
        results.(methods{i}).orthogonality_errors = zeros(length(test_cases), 1);
        results.(methods{i}).diagonal_errors = zeros(length(test_cases), 1);
    end

    for i = 1:length(test_cases)
        A = test_cases(i).matrix;
        fprintf('测试案例 %d: %d×%d 矩阵\n', i, size(A, 1), size(A, 2));

        for j = 1:length(methods)
            switch methods{j}
                case 'orthogonal'
                    [Q, D] = orthogonal_diagonalization(A);
                    C = Q;
                case 'completing'
                    [P, D] = completing_square_method(A);
                    C = P' \ eye(size(P, 1));
                case 'elementary'
                    [P, D] = elementary_transformation_method(A);
                    C = P' \ eye(size(P, 1));
            end

            A_reconstructed = C * D * C';
            reconstruction_error = norm(A - A_reconstructed, 'fro') / norm(A, 'fro');
            results.(methods{j}).reconstruction_errors(i) = reconstruction_error;

            if strcmp(methods{j}, 'orthogonal')
                orthogonality_error = norm(Q' * Q - eye(size(Q, 1)), 'fro');
                results.(methods{j}).orthogonality_errors(i) = orthogonality_error;
            end

            off_diagonal = D - diag(diag(D));
            diagonal_error = norm(off_diagonal, 'fro') / norm(D, 'fro');
            results.(methods{j}).diagonal_errors(i) = diagonal_error;
        end
    end

    for j = 1:length(methods)
        results.(methods{j}).mean_reconstruction_error = mean(results.(methods{j}).reconstruction_errors);
        results.(methods{j}).max_reconstruction_error = max(results.(methods{j}).reconstruction_errors);
        results.(methods{j}).mean_diagonal_error = mean(results.(methods{j}).diagonal_errors);
        results.(methods{j}).max_diagonal_error = max(results.(methods{j}).diagonal_errors);

        if strcmp(methods{j}, 'orthogonal')
            results.(methods{j}).mean_orthogonality_error = mean(results.(methods{j}).orthogonality_errors);
            results.(methods{j}).max_orthogonality_error = max(results.(methods{j}).orthogonality_errors);
        end
    end
end

function test_cases = generate_test_cases()
    test_cases = [];

    A1 = [2, -1, 0; -1, 2, -1; 0, -1, 2];
    test_cases = [test_cases; struct('matrix', A1, 'description', '三对角矩阵')];

    A2 = [4, 1, 1; 1, 4, 1; 1, 1, 4];
    test_cases = [test_cases; struct('matrix', A2, 'description', '全1矩阵加对角')];

    A3 = [1, 2, 3; 2, 5, 6; 3, 6, 9];
    test_cases = [test_cases; struct('matrix', A3, 'description', '秩2矩阵')];

    A4 = randn(5);
    A4 = (A4 + A4') / 2;
    test_cases = [test_cases; struct('matrix', A4, 'description', '随机5×5矩阵')];

    A5 = diag([1, 2, 3, 4, 5, 6]);
    test_cases = [test_cases; struct('matrix', A5, 'description', '对角矩阵')];

    A6 = ones(4);
    test_cases = [test_cases; struct('matrix', A6, 'description', '全1矩阵')];

    A7 = [2, 1, 0, 0; 1, 2, 1, 0; 0, 1, 2, 1; 0, 0, 1, 2];
    test_cases = [test_cases; struct('matrix', A7, 'description', '4×4三对角矩阵')];

    A8 = [5, 2, 1; 2, 3, 1; 1, 1, 2];
    test_cases = [test_cases; struct('matrix', A8, 'description', '正定矩阵')];
end
