function main_experiment(seed)
    clc;
    clearvars -except seed;
    close all;

    if nargin < 1
        seed = 20260329;
    end
    rng(seed, 'twister');

    fprintf('=================================================\\n');
    fprintf('Random seed: %d\\n', seed);
    fprintf('实对称矩阵对角化方法对比分析实验\n');
    fprintf('=================================================\n\n');

    fprintf('实验1: 理论基础验证\n');
    fprintf('----------------------------------------\n');
    test_theoretical_basis();
    fprintf('\n');

    fprintf('实验2: 效率对比分析\n');
    fprintf('----------------------------------------\n');
    efficiency_results = efficiency_comparison([5, 10, 20, 50], 10);
    plot_efficiency_results(efficiency_results);
    fprintf('\n');

    fprintf('实验3: 精度对比分析\n');
    fprintf('----------------------------------------\n');
    precision_results = precision_comparison();
    plot_precision_results(precision_results);
    fprintf('\n');

    fprintf('实验4: 可视化展示\n');
    fprintf('----------------------------------------\n');
    demonstrate_visualization();
    fprintf('\n');

    fprintf('实验5: 考研案例分析\n');
    fprintf('----------------------------------------\n');
    exam_results = exam_case_analysis();
    fprintf('\n');

    fprintf('实验6: 综合性能评价\n');
    fprintf('----------------------------------------\n');
    comprehensive_evaluation(efficiency_results, precision_results, exam_results);
    export_metrics_and_data(efficiency_results, precision_results, exam_results, seed);
    fprintf('\n');

    fprintf('=================================================\\n');
    fprintf('实验完成！所有结果已保存。\n');
    fprintf('=================================================\\n');
end

function test_theoretical_basis()
    fprintf('验证实对称矩阵的基本性质:\n\n');

    A = [2, -1, 0; -1, 2, -1; 0, -1, 2];
    fprintf('测试矩阵A:\n');
    disp(A);

    fprintf('\n性质1: 特征值全为实数\n');
    eigenvalues = eig(A);
    fprintf('特征值: ');
    disp(eigenvalues);
    if all(abs(imag(eigenvalues)) < 1e-10)
        fprintf('✓ 验证通过：所有特征值均为实数\n');
    else
        fprintf('✗ 验证失败\n');
    end

    fprintf('\n性质2: 不同特征值的特征向量正交\n');
    [V, D] = eig(A);
    eigenvalues = diag(D);
    unique_vals = unique(round(eigenvalues, 6));
    if length(unique_vals) > 1
        for i = 1:length(unique_vals)-1
            for j = i+1:length(unique_vals)
                idx1 = find(abs(eigenvalues - unique_vals(i)) < 1e-6);
                idx2 = find(abs(eigenvalues - unique_vals(j)) < 1e-6);
                v1 = V(:, idx1(1));
                v2 = V(:, idx2(1));
                dot_product = abs(v1' * v2);
                fprintf('特征值%.2f和%.2f的特征向量内积: %.2e\n', ...
                    unique_vals(i), unique_vals(j), dot_product);
                if dot_product < 1e-6
                    fprintf('✓ 验证通过：特征向量正交\n');
                end
            end
        end
    else
        fprintf('所有特征值相同，跳过正交性验证\n');
    end

    fprintf('\n性质3: 必可对角化\n');
    [Q, D] = orthogonal_diagonalization(A);
    fprintf('正交对角化结果:\n');
    fprintf('Q = \n');
    disp(Q);
    fprintf('D = \n');
    disp(D);

    A_reconstructed = Q * D * Q';
    reconstruction_error = norm(A - A_reconstructed, 'fro');
    fprintf('重构误差: %.2e\n', reconstruction_error);
    if reconstruction_error < 1e-6
        fprintf('✓ 验证通过：矩阵可对角化\n');
    else
        fprintf('✗ 验证失败\n');
    end
end

function plot_efficiency_results(results)
    figure('Position', [100, 100, 1000, 600]);

    subplot(2, 2, 1);
    methods = {'orthogonal', 'completing', 'elementary'};
    method_names = {'正交变换法', '配方法', '初等变换法'};
    colors = {'r', 'g', 'b'};

    for i = 1:length(methods)
        errorbar(results.matrix_sizes, results.(methods{i}).mean_times, ...
            results.(methods{i}).std_times, '-o', 'Color', colors{i}, ...
            'LineWidth', 2, 'MarkerSize', 8);
        hold on;
    end
    xlabel('矩阵大小');
    ylabel('平均计算时间 (秒)');
    title('各方法计算时间对比');
    legend(method_names, 'Location', 'best');
    grid on;
    hold off;

    subplot(2, 2, 2);
    for i = 1:length(methods)
        loglog(results.matrix_sizes, results.(methods{i}).mean_times, '-o', ...
            'Color', colors{i}, 'LineWidth', 2, 'MarkerSize', 8);
        hold on;
    end
    xlabel('矩阵大小');
    ylabel('平均计算时间 (秒)');
    title('计算时间对数坐标');
    legend(method_names, 'Location', 'best');
    grid on;
    hold off;

    subplot(2, 2, 3);
    time_ratios = zeros(length(results.matrix_sizes), 2);
    for i = 1:length(results.matrix_sizes)
        time_ratios(i, 1) = results.completing.mean_times(i) / results.orthogonal.mean_times(i);
        time_ratios(i, 2) = results.elementary.mean_times(i) / results.orthogonal.mean_times(i);
    end
    bar(time_ratios);
    xlabel('矩阵大小');
    ylabel('时间比率 (相对于正交变换法)');
    title('相对计算效率');
    legend({'配方法/正交变换法', '初等变换法/正交变换法'}, 'Location', 'best');
    grid on;

    subplot(2, 2, 4);
    complexity_analysis = analyze_complexity(results);
    display(complexity_analysis);
    text(0.1, 0.5, sprintf(complexity_analysis), 'Units', 'normalized', ...
        'VerticalAlignment', 'middle', 'FontSize', 10, 'Interpreter', 'none');
    axis off;
    title('复杂度分析');

    saveas(gcf, 'efficiency_comparison.png');
end

function analysis = analyze_complexity(results)
    analysis = '复杂度分析:\n\n';

    methods = {'orthogonal', 'completing', 'elementary'};
    method_names = {'正交变换法', '配方法', '初等变换法'};

    for i = 1:length(methods)
        analysis = sprintf('%s%s:\n', analysis, method_names{i});

        times = results.(methods{i}).mean_times;
        sizes = results.matrix_sizes;

        if length(times) >= 3
            log_times = log(times);
            log_sizes = log(sizes);
            p = polyfit(log_sizes, log_times, 1);
            complexity = p(1);

            analysis = sprintf('%s  时间复杂度: O(n^{%.2f})\n', analysis, complexity);

            if complexity < 2.5
                analysis = sprintf('%s  评价: 高效\n', analysis);
            elseif complexity < 3.5
                analysis = sprintf('%s  评价: 中等\n', analysis);
            else
                analysis = sprintf('%s  评价: 较慢\n', analysis);
            end
        end
        analysis = sprintf('%s\n', analysis);
    end
end

function plot_precision_results(results)
    figure('Position', [100, 100, 1000, 600]);

    methods = {'orthogonal', 'completing', 'elementary'};
    method_names = {'正交变换法', '配方法', '初等变换法'};
    colors = {'r', 'g', 'b'};

    subplot(2, 2, 1);
    min_err = 1e-20;
    for i = 1:length(methods)
        err = results.(methods{i}).reconstruction_errors;
        err = max(err, min_err);
        semilogy(1:results.num_cases, err, ...
            '-o', 'Color', colors{i}, 'LineWidth', 2, 'MarkerSize', 8);
        hold on;
    end
    xlabel('测试案例编号');
    ylabel('重构误差 (对数坐标)');
    ylim([min_err, 1e-10]);
    title('各方法重构精度对比');
    legend(method_names, 'Location', 'best');
    grid on;
    hold off;

    subplot(2, 2, 2);
    mean_errors = [results.orthogonal.mean_reconstruction_error, ...
        results.completing.mean_reconstruction_error, ...
        results.elementary.mean_reconstruction_error];
    bar(mean_errors);
    set(gca, 'XTickLabel', method_names);
    ylabel('平均重构误差');
    title('平均精度对比');
    grid on;

    subplot(2, 2, 3);
    for i = 1:length(methods)
        diag_err = results.(methods{i}).diagonal_errors;
        diag_err = max(diag_err, min_err);
        semilogy(1:results.num_cases, diag_err, ...
            '-s', 'Color', colors{i}, 'LineWidth', 2, 'MarkerSize', 8);
        hold on;
    end
    xlabel('测试案例编号');
    ylabel('对角化误差 (对数坐标)');
    ylim([min_err, 1e-10]);
    title('各方法对角化精度对比');
    legend(method_names, 'Location', 'best');
    grid on;
    hold off;

    subplot(2, 2, 4);
    summary_text = '精度总结:\n\n';
    for i = 1:length(methods)
        summary_text = sprintf('%s%s:\n', summary_text, method_names{i});
        summary_text = sprintf('%s  平均重构误差: %.2e\n', summary_text, ...
            results.(methods{i}).mean_reconstruction_error);
        summary_text = sprintf('%s  最大重构误差: %.2e\n', summary_text, ...
            results.(methods{i}).max_reconstruction_error);
        summary_text = sprintf('%s  平均对角化误差: %.2e\n\n', summary_text, ...
            results.(methods{i}).mean_diagonal_error);
    end
    text(0.1, 0.5, sprintf(summary_text), 'Units', 'normalized', ...
        'VerticalAlignment', 'middle', 'FontSize', 9, 'Interpreter', 'none');
    axis off;
    title('精度分析总结');

    saveas(gcf, 'precision_comparison.png');
end

function demonstrate_visualization()
    A = [2, -1, 0; -1, 2, -1; 0, -1, 2];

    fprintf('演示正交变换法的可视化:\n');
    visualize_quadratic_transformation(A, 'orthogonal');
    pause(1);

    fprintf('演示配方法的可视化:\n');
    visualize_quadratic_transformation(A, 'completing');
    pause(1);

    fprintf('演示初等变换法的可视化:\n');
    visualize_quadratic_transformation(A, 'elementary');

    saveas(gcf, 'visualization_demo.png');
end

function comprehensive_evaluation(efficiency_results, precision_results, exam_results)
    fprintf('\n========== 综合性能评价 ==========\n\n');

    methods = {'orthogonal', 'completing', 'elementary'};
    method_names = {'正交变换法', '配方法', '初等变换法'};

    scores = struct();
    for i = 1:length(methods)
        scores.(methods{i}).efficiency = 0;
        scores.(methods{i}).precision = 0;
        scores.(methods{i}).applicability = 0;
        scores.(methods{i}).total = 0;
    end

    fprintf('1. 效率评分 (满分100):\n');
    avg_times = [mean(efficiency_results.orthogonal.mean_times), ...
        mean(efficiency_results.completing.mean_times), ...
        mean(efficiency_results.elementary.mean_times)];
    min_time = min(avg_times);
    for i = 1:length(methods)
        efficiency_score = 100 * (min_time / avg_times(i));
        scores.(methods{i}).efficiency = efficiency_score;
        fprintf('   %s: %.1f分\n', method_names{i}, efficiency_score);
    end

    fprintf('\n2. 精度评分 (满分100):\n');
    avg_errors = [precision_results.orthogonal.mean_reconstruction_error, ...
        precision_results.completing.mean_reconstruction_error, ...
        precision_results.elementary.mean_reconstruction_error];
    min_error = min(avg_errors);
    for i = 1:length(methods)
        precision_score = 100 * (min_error / avg_errors(i));
        scores.(methods{i}).precision = precision_score;
        fprintf('   %s: %.1f分\n', method_names{i}, precision_score);
    end

    fprintf('\n3. 适用性评分 (满分100):\n');
    applicability_scores = [90, 80, 85];
    applicability_desc = {'保持几何性质，适用范围广', ...
        '二次型标准化，计算简单', '合同变换，步骤清晰'};
    for i = 1:length(methods)
        scores.(methods{i}).applicability = applicability_scores(i);
        fprintf('   %s: %d分 - %s\n', method_names{i}, ...
            applicability_scores(i), applicability_desc{i});
    end

    fprintf('\n4. 综合评分:\n');
    weights = [0.4, 0.3, 0.3];
    for i = 1:length(methods)
        total_score = weights(1) * scores.(methods{i}).efficiency + ...
            weights(2) * scores.(methods{i}).precision + ...
            weights(3) * scores.(methods{i}).applicability;
        scores.(methods{i}).total = total_score;
        fprintf('   %s: %.1f分\n', method_names{i}, total_score);
    end

    fprintf('\n========== 最终结论 ==========\n\n');

    [~, best_idx] = max([scores.orthogonal.total, ...
        scores.completing.total, scores.elementary.total]);

    fprintf('综合最优方法: %s (%.1f分)\n\n', ...
        method_names{best_idx}, scores.(methods{best_idx}).total);

    fprintf('方法选择建议:\n');
    fprintf('----------------------------------------\n');
    fprintf('【正交变换法】\n');
    fprintf('  适用场景: 需要求特征值和特征向量、保持几何性质\n');
    fprintf('  优势: 结果精确，几何意义明确\n');
    fprintf('  劣势: 计算量相对较大\n\n');

    fprintf('【配方法】\n');
    fprintf('  适用场景: 二次型标准化、手工计算\n');
    fprintf('  优势: 步骤清晰，易于理解\n');
    fprintf('  劣势: 可能不保持正交性\n\n');

    fprintf('【初等变换法】\n');
    fprintf('  适用场景: 合同变换、需要变换矩阵\n');
    fprintf('  优势: 系统性强，适合编程实现\n');
    fprintf('  劣势: 计算步骤较多\n\n');

    fprintf('考研解题建议:\n');
    fprintf('----------------------------------------\n');
    fprintf('1. 题目要求正交对角化 → 使用正交变换法\n');
    fprintf('2. 题目要求化为标准形 → 优先使用配方法\n');
    fprintf('3. 题目涉及合同变换 → 使用初等变换法\n');
    fprintf('4. 需要判断正定性 → 正交变换法最直接\n');
    fprintf('5. 矩阵阶数较高 → 建议使用MATLAB辅助计算\n');

    fprintf('\n实验数据已保存至当前目录。\n');
end



function export_metrics_and_data(efficiency_results, precision_results, exam_results, seed)
    analysis_fid = fopen('analysis_metrics.txt', 'w');
    fprintf(analysis_fid, 'EFF_MEAN_ORTH=%.8g,%.8g,%.8g,%.8g,\n', efficiency_results.orthogonal.mean_times(1:4));
    fprintf(analysis_fid, 'EFF_MEAN_COMP=%.8g,%.8g,%.8g,%.8g,\n', efficiency_results.completing.mean_times(1:4));
    fprintf(analysis_fid, 'EFF_MEAN_ELEM=%.8g,%.8g,%.8g,%.8g,\n', efficiency_results.elementary.mean_times(1:4));
    fprintf(analysis_fid, 'PRE_MEAN_RECON_ORTH=%.9e\n', precision_results.orthogonal.mean_reconstruction_error);
    fprintf(analysis_fid, 'PRE_MEAN_RECON_COMP=%.9e\n', precision_results.completing.mean_reconstruction_error);
    fprintf(analysis_fid, 'PRE_MEAN_RECON_ELEM=%.9e\n', precision_results.elementary.mean_reconstruction_error);
    fprintf(analysis_fid, 'PRE_MAX_RECON_ORTH=%.9e\n', precision_results.orthogonal.max_reconstruction_error);
    fprintf(analysis_fid, 'PRE_MAX_RECON_COMP=%.9e\n', precision_results.completing.max_reconstruction_error);
    fprintf(analysis_fid, 'PRE_MAX_RECON_ELEM=%.9e\n', precision_results.elementary.max_reconstruction_error);
    fprintf(analysis_fid, 'PRE_MEAN_DIAG_ORTH=%.9g\n', precision_results.orthogonal.mean_diagonal_error);
    fprintf(analysis_fid, 'PRE_MEAN_DIAG_COMP=%.9g\n', precision_results.completing.mean_diagonal_error);
    fprintf(analysis_fid, 'PRE_MEAN_DIAG_ELEM=%.9g\n', precision_results.elementary.mean_diagonal_error);
    fclose(analysis_fid);

    fastest_counts = zeros(1, 3);
    accurate_counts = zeros(1, 3);
    time_acc = zeros(1, 3);
    err_acc = zeros(1, 3);
    num_cases = length(exam_results.cases);

    for i = 1:num_cases
        times = [exam_results.cases{i}.orthogonal.time, exam_results.cases{i}.completing.time, exam_results.cases{i}.elementary.time];
        errs = [exam_results.cases{i}.orthogonal.error, exam_results.cases{i}.completing.error, exam_results.cases{i}.elementary.error];

        [~, idx_t] = min(times);
        [~, idx_e] = min(errs);
        fastest_counts(idx_t) = fastest_counts(idx_t) + 1;
        accurate_counts(idx_e) = accurate_counts(idx_e) + 1;
        time_acc = time_acc + times;
        err_acc = err_acc + errs;
    end

    avg_time = time_acc / num_cases;
    avg_err = err_acc / num_cases;

    exam_fid = fopen('exam_metrics.txt', 'w');
    fprintf(exam_fid, 'FASTEST_COUNTS=%d,%d,%d\n', fastest_counts);
    fprintf(exam_fid, 'ACCURATE_COUNTS=%d,%d,%d\n', accurate_counts);
    fprintf(exam_fid, 'AVG_TIME=%.10g,%.10g,%.10g\n', avg_time);
    fprintf(exam_fid, 'AVG_ERR=%.9e,%.9e,%.9e\n', avg_err);
    fclose(exam_fid);

    save('analysis_data.mat', 'seed', 'efficiency_results', 'precision_results', 'exam_results');
end


