function results = exam_case_analysis()
    results = struct();
    results.cases = {};
    
    case1.matrix = [2, -1, 0; -1, 2, -1; 0, -1, 2];
    case1.description = '考研案例1：三对角矩阵对角化';
    case1.question = '求矩阵A = [2 -1 0; -1 2 -1; 0 -1 2]的正交对角化';
    results.cases{1} = case1;
    
    case2.matrix = [1, 2, 0; 2, 5, 0; 0, 0, 3];
    case2.description = '考研案例2：块对角矩阵';
    case2.question = '用配方法将二次型f = x1^2 + 5x2^2 + 3x3^2 + 4x1x2化为标准形';
    results.cases{2} = case2;
    
    case3.matrix = [0, 1, 1; 1, 0, 1; 1, 1, 0];
    case3.description = '考研案例3：非对角占优矩阵';
    case3.question = '判断二次型f = 2x1x2 + 2x1x3 + 2x2x3的正定性并化为标准形';
    results.cases{3} = case3;
    
    case4.matrix = [2, 2, -2; 2, 5, -4; -2, -4, 5];
    case4.description = '考研案例4：正定矩阵';
    case4.question = '证明矩阵A = [2 2 -2; 2 5 -4; -2 -4 5]正定，并求其正交对角化';
    results.cases{4} = case4;
    
    case5.matrix = [1, 1, 1; 1, 1, 1; 1, 1, 1];
    case5.description = '考研案例5：秩1矩阵';
    case5.question = '将二次型f = (x1 + x2 + x3)^2化为标准形，并指出其惯性指数';
    results.cases{5} = case5;
    
    case6.matrix = [4, 2, 2; 2, 4, 2; 2, 2, 4];
    case6.description = '考研案例6：特殊结构矩阵';
    case6.question = '求矩阵A = [4 2 2; 2 4 2; 2 2 4]的特征值和特征向量，并写出正交对角化';
    results.cases{6} = case6;
    
    methods = {'orthogonal', 'completing', 'elementary'};
    method_names = {'正交变换法', '配方法', '初等变换法'};
    
    for i = 1:length(results.cases)
        case_data = results.cases{i};
        A = case_data.matrix;
        
        fprintf('\n========== %s ==========\n', case_data.description);
        fprintf('题目: %s\n', case_data.question);
        fprintf('矩阵A:\n');
        disp(A);
        
        case_results = struct();
        case_results.matrix = A;
        case_results.description = case_data.description;
        case_results.question = case_data.question;
        
        for j = 1:length(methods)
            fprintf('\n--- %s ---\n', method_names{j});
            
            tic;
            [C, D, method_info] = quadratic_standardization(A, methods{j});
            elapsed_time = toc;
            
            fprintf('变换矩阵C:\n');
            disp(C);
            fprintf('对角矩阵D:\n');
            disp(D);
            fprintf('计算时间: %.6f 秒\n', elapsed_time);
            fprintf('%s\n', method_info);
            
            A_reconstructed = C * D * C';
            reconstruction_error = norm(A - A_reconstructed, 'fro') / norm(A, 'fro');
            fprintf('重构误差: %.2e\n', reconstruction_error);
            
            case_results.(methods{j}).C = C;
            case_results.(methods{j}).D = D;
            case_results.(methods{j}).time = elapsed_time;
            case_results.(methods{j}).info = method_info;
            case_results.(methods{j}).error = reconstruction_error;
        end
        
        results.cases{i} = case_results;
        
        fprintf('\n--- 方法对比 ---\n');
        for j = 1:length(methods)
            fprintf('%s: 时间=%.6fs, 误差=%.2e\n', ...
                method_names{j}, ...
                case_results.(methods{j}).time, ...
                case_results.(methods{j}).error);
        end
        
        [~, best_time_idx] = min([case_results.orthogonal.time, ...
            case_results.completing.time, case_results.elementary.time]);
        fprintf('最快方法: %s\n', method_names{best_time_idx});
        
        [~, best_error_idx] = min([case_results.orthogonal.error, ...
            case_results.completing.error, case_results.elementary.error]);
        fprintf('最精确方法: %s\n', method_names{best_error_idx});
    end
    
    fprintf('\n========== 总体分析 ==========\n');
    analyze_overall_performance(results);
end

function analyze_overall_performance(results)
    methods = {'orthogonal', 'completing', 'elementary'};
    method_names = {'正交变换法', '配方法', '初等变换法'};
    
    fprintf('\n各方法平均性能:\n');
    for j = 1:length(methods)
        total_time = 0;
        total_error = 0;
        for i = 1:length(results.cases)
            total_time = total_time + results.cases{i}.(methods{j}).time;
            total_error = total_error + results.cases{i}.(methods{j}).error;
        end
        avg_time = total_time / length(results.cases);
        avg_error = total_error / length(results.cases);
        fprintf('%s: 平均时间=%.6fs, 平均误差=%.2e\n', ...
            method_names{j}, avg_time, avg_error);
    end
    
    fprintf('\n方法适用性建议:\n');
    fprintf('1. 正交变换法: 适用于需要保持几何性质、求特征值和特征向量的问题\n');
    fprintf('2. 配方法: 适用于二次型标准化，计算相对简单\n');
    fprintf('3. 初等变换法: 适用于需要合同变换的问题，步骤清晰\n');
end