function results = efficiency_comparison(matrix_sizes, num_trials)
    if nargin < 1
        matrix_sizes = [5, 10, 20, 50, 100];
    end
    if nargin < 2
        num_trials = 10;
    end

    results = struct();
    results.matrix_sizes = matrix_sizes;
    results.num_trials = num_trials;

    methods = {'orthogonal', 'completing', 'elementary'};
    method_names = {'正交变换法', '配方法', '初等变换法'};

    for i = 1:length(methods)
        results.(methods{i}).times = zeros(length(matrix_sizes), num_trials);
        results.(methods{i}).mean_times = zeros(length(matrix_sizes), 1);
        results.(methods{i}).std_times = zeros(length(matrix_sizes), 1);
    end

    for i = 1:length(matrix_sizes)
        n = matrix_sizes(i);
        fprintf('正在测试 %d×%d 矩阵...\n', n, n);

        for trial = 1:num_trials
            A = randn(n);
            A = (A + A') / 2;

            for j = 1:length(methods)
                tic;
                switch methods{j}
                    case 'orthogonal'
                        [~, ~] = orthogonal_diagonalization(A);
                    case 'completing'
                        [~, ~] = completing_square_method(A);
                    case 'elementary'
                        [~, ~] = elementary_transformation_method(A);
                end
                elapsed_time = toc;

                results.(methods{j}).times(i, trial) = elapsed_time;
            end
        end

        for j = 1:length(methods)
            results.(methods{j}).mean_times(i) = mean(results.(methods{j}).times(i, :));
            results.(methods{j}).std_times(i) = std(results.(methods{j}).times(i, :));
        end
    end

    results.summary = [];
    for i = 1:length(matrix_sizes)
        row = struct();
        row.matrix_size = matrix_sizes(i);
        for j = 1:length(methods)
            row.(methods{j}) = results.(methods{j}).mean_times(i);
        end
        results.summary = [results.summary; row];
    end
end
