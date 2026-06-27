# 实对称矩阵对角化方法对比分析 - 使用指南

## 目录

1. [快速开始](#快速开始)
2. [详细使用说明](#详细使用说明)
3. [函数参考](#函数参考)
4. [实验流程](#实验流程)
5. [结果解读](#结果解读)
6. [常见问题](#常见问题)
7. [进阶使用](#进阶使用)

## 快速开始

### 最简单的使用方式

1. 打开MATLAB
2. 将所有.m文件复制到工作目录
3. 在命令窗口输入:

```matlab
main_experiment
```

4. 等待实验完成，查看控制台输出和生成的图形

### 预期输出

运行后，你将看到:
- 控制台输出详细的实验过程和结果
- 三个图形窗口显示效率对比、精度对比和可视化结果
- 三个PNG图像文件保存在当前目录

## 详细使用说明

### 1. 环境配置

#### 检查MATLAB版本

```matlab
version
```

确保使用MATLAB R2020a或更高版本。

#### 设置工作目录

```matlab
cd 'f:\TRAE\Trae_international\projects_2026\03\3-13-2701721715044001777_750\ed1_cn'
```

#### 检查文件完整性

```matlab
ls *.m
```

应该看到以下文件:
- main_experiment.m
- orthogonal_diagonalization.m
- completing_square_method.m
- elementary_transformation_method.m
- quadratic_standardization.m
- efficiency_comparison.m
- precision_comparison.m
- visualize_transformation.m
- exam_case_analysis.m

### 2. 基础使用

#### 示例1: 对角化一个矩阵

```matlab
% 定义一个实对称矩阵
A = [2, -1, 0; -1, 2, -1; 0, -1, 2];

% 使用正交变换法
[Q, D, eigenvalues] = orthogonal_diagonalization(A);

% 显示结果
disp('正交矩阵Q:');
disp(Q);
disp('对角矩阵D:');
disp(D);
disp('特征值:');
disp(eigenvalues);
```

#### 示例2: 二次型标准化

```matlab
% 定义二次型矩阵
A = [1, 2, 0; 2, 5, 0; 0, 0, 3];

% 使用配方法标准化
[C, D, info] = quadratic_standardization(A, 'completing');

% 显示结果
disp('变换矩阵C:');
disp(C);
disp('标准形矩阵D:');
disp(D);
disp('方法信息:');
disp(info);
```

#### 示例3: 可视化变换过程

```matlab
% 定义矩阵
A = [2, -1, 0; -1, 2, -1; 0, -1, 2];

% 可视化正交变换过程
figure;
visualize_quadratic_transformation(A, 'orthogonal');

% 可视化配方法过程
figure;
visualize_quadratic_transformation(A, 'completing');
```

### 3. 单独运行实验

#### 运行效率对比实验

```matlab
% 定义测试的矩阵大小
matrix_sizes = [5, 10, 20, 50];

% 定义重复次数
num_trials = 10;

% 运行效率对比
results = efficiency_comparison(matrix_sizes, num_trials);

% 查看结果
disp(results.summary);
```

#### 运行精度对比实验

```matlab
% 使用默认测试案例
results = precision_comparison();

% 查看平均误差
fprintf('正交变换法平均误差: %.2e\n', results.orthogonal.mean_reconstruction_error);
fprintf('配方法平均误差: %.2e\n', results.completing.mean_reconstruction_error);
fprintf('初等变换法平均误差: %.2e\n', results.elementary.mean_reconstruction_error);
```

#### 运行考研案例分析

```matlab
% 运行考研案例分析
results = exam_case_analysis();

% 查看特定案例
case_num = 1;
fprintf('案例%d: %s\n', case_num, results.cases{case_num}.description);
fprintf('题目: %s\n', results.cases{case_num}.question);
```

## 函数参考

### orthogonal_diagonalization

**功能**: 使用正交变换法对角化实对称矩阵

**语法**:
```matlab
[Q, D, eigenvalues] = orthogonal_diagonalization(A)
```

**输入参数**:
- `A`: 实对称矩阵 (n×n)

**输出参数**:
- `Q`: 正交矩阵 (n×n)
- `D`: 对角矩阵 (n×n)
- `eigenvalues`: 特征值向量 (n×1)

**示例**:
```matlab
A = [2, -1, 0; -1, 2, -1; 0, -1, 2];
[Q, D, eigenvalues] = orthogonal_diagonalization(A);
```

**注意事项**:
- 输入矩阵必须是实对称矩阵
- 如果矩阵不对称，会报错
- 特征值按降序排列

### completing_square_method

**功能**: 使用配方法对角化实对称矩阵

**语法**:
```matlab
[P, D, steps] = completing_square_method(A)
```

**输入参数**:
- `A`: 实对称矩阵 (n×n)

**输出参数**:
- `P`: 变换矩阵 (n×n)
- `D`: 对角矩阵 (n×n)
- `steps`: 步骤记录 (cell数组)

**示例**:
```matlab
A = [1, 2, 0; 2, 5, 0; 0, 0, 3];
[P, D, steps] = completing_square_method(A);

% 查看步骤
for i = 1:length(steps)
    disp(steps{i});
end
```

### elementary_transformation_method

**功能**: 使用初等变换法对角化实对称矩阵

**语法**:
```matlab
[P, D, steps] = elementary_transformation_method(A)
```

**输入参数**:
- `A`: 实对称矩阵 (n×n)

**输出参数**:
- `P`: 变换矩阵 (n×n)
- `D`: 对角矩阵 (n×n)
- `steps`: 步骤记录 (cell数组)

**示例**:
```matlab
A = [2, -1, 0; -1, 2, -1; 0, -1, 2];
[P, D, steps] = elementary_transformation_method(A);
```

### quadratic_standardization

**功能**: 二次型标准化

**语法**:
```matlab
[C, D, method_info] = quadratic_standardization(A, method)
```

**输入参数**:
- `A`: 实对称矩阵 (n×n)
- `method`: 方法选择 ('orthogonal', 'completing', 'elementary')

**输出参数**:
- `C`: 变换矩阵 (n×n)
- `D`: 对角矩阵 (n×n)
- `method_info`: 方法信息字符串

**示例**:
```matlab
A = [1, 2, 0; 2, 5, 0; 0, 0, 3];

% 使用正交变换法
[C1, D1, info1] = quadratic_standardization(A, 'orthogonal');

% 使用配方法
[C2, D2, info2] = quadratic_standardization(A, 'completing');

% 使用初等变换法
[C3, D3, info3] = quadratic_standardization(A, 'elementary');
```

### efficiency_comparison

**功能**: 效率对比实验

**语法**:
```matlab
results = efficiency_comparison(matrix_sizes, num_trials)
```

**输入参数**:
- `matrix_sizes`: 矩阵大小数组 (可选，默认[5, 10, 20, 50, 100])
- `num_trials`: 重复次数 (可选，默认10)

**输出参数**:
- `results`: 包含详细时间数据的结构体

**示例**:
```matlab
% 使用默认参数
results = efficiency_comparison();

% 自定义参数
results = efficiency_comparison([5, 10, 20, 50], 5);

% 访问结果
disp(results.matrix_sizes);
disp(results.orthogonal.mean_times);
```

### precision_comparison

**功能**: 精度对比实验

**语法**:
```matlab
results = precision_comparison(test_cases)
```

**输入参数**:
- `test_cases`: 测试案例数组 (可选，默认使用内置案例)

**输出参数**:
- `results`: 包含精度数据的结构体

**示例**:
```matlab
% 使用默认测试案例
results = precision_comparison();

% 自定义测试案例
test_cases = [];
A1 = [2, -1, 0; -1, 2, -1; 0, -1, 2];
test_cases = [test_cases; struct('matrix', A1, 'description', '三对角矩阵')];
results = precision_comparison(test_cases);
```

### visualize_transformation

**功能**: 可视化变换过程

**语法**:
```matlab
visualize_quadratic_transformation(A, method)
```

**输入参数**:
- `A`: 实对称矩阵 (n×n)
- `method`: 方法选择 ('orthogonal', 'completing', 'elementary')

**示例**:
```matlab
A = [2, -1, 0; -1, 2, -1; 0, -1, 2];

% 可视化正交变换
figure;
visualize_quadratic_transformation(A, 'orthogonal');

% 可视化配方法
figure;
visualize_quadratic_transformation(A, 'completing');
```

### exam_case_analysis

**功能**: 考研案例分析

**语法**:
```matlab
results = exam_case_analysis()
```

**输出参数**:
- `results`: 包含考研案例分析结果的结构体

**示例**:
```matlab
results = exam_case_analysis();

% 查看所有案例
for i = 1:length(results.cases)
    fprintf('案例%d: %s\n', i, results.cases{i}.description);
end
```

## 实验流程

### 完整实验流程

1. **准备阶段**
   ```matlab
   % 设置工作目录
   cd '你的工作目录';

   % 检查文件
   ls *.m;
   ```

2. **运行主实验**
   ```matlab
   % 运行完整实验
   main_experiment;
   ```

3. **查看结果**
   ```matlab
   % 查看工作空间变量
   whos

   % 查看特定结果
   disp(efficiency_results);
   disp(precision_results);
   disp(exam_results);
   ```

4. **保存结果**
   ```matlab
   % 保存工作空间
   save('experiment_results.mat');

   % 保存图形
   saveas(gcf, 'my_figure.png');
   ```

### 自定义实验流程

```matlab
% 1. 定义测试矩阵
A = [2, -1, 0; -1, 2, -1; 0, -1, 2];

% 2. 运行三种方法
[Q1, D1] = orthogonal_diagonalization(A);
[P2, D2] = completing_square_method(A);
[P3, D3] = elementary_transformation_method(A);

% 3. 计算重构误差
error1 = norm(A - Q1*D1*Q1', 'fro') / norm(A, 'fro');
error2 = norm(A - inv(P2)*D2*inv(P2)', 'fro') / norm(A, 'fro');
error3 = norm(A - inv(P3)*D3*inv(P3)', 'fro') / norm(A, 'fro');

% 4. 显示结果
fprintf('正交变换法误差: %.2e\n', error1);
fprintf('配方法误差: %.2e\n', error2);
fprintf('初等变换法误差: %.2e\n', error3);

% 5. 可视化
figure;
subplot(1,3,1); visualize_quadratic_transformation(A, 'orthogonal');
subplot(1,3,2); visualize_quadratic_transformation(A, 'completing');
subplot(1,3,3); visualize_quadratic_transformation(A, 'elementary');
```

## 结果解读

### 效率对比结果解读

**时间数据**:
- `mean_times`: 平均计算时间
- `std_times`: 时间标准差
- `times`: 原始时间数据

**解读要点**:
1. 时间越短，效率越高
2. 标准差越小，稳定性越好
3. 观察时间随矩阵大小的增长趋势

**示例解读**:
```matlab
results = efficiency_comparison([5, 10, 20], 5);

% 查看平均时间
disp(results.orthogonal.mean_times);
disp(results.completing.mean_times);
disp(results.elementary.mean_times);

% 计算时间比率
ratio = results.completing.mean_times ./ results.orthogonal.mean_times;
fprintf('配方法比正交变换法快 %.2f 倍\n', mean(ratio));
```

### 精度对比结果解读

**误差数据**:
- `reconstruction_errors`: 重构误差
- `diagonal_errors`: 对角化误差
- `orthogonality_errors`: 正交性误差（仅正交变换法）

**解读要点**:
1. 误差越小，精度越高
2. 重构误差反映整体准确性
3. 对角化误差反映对角化质量

**示例解读**:
```matlab
results = precision_comparison();

% 查看平均误差
fprintf('正交变换法平均重构误差: %.2e\n', ...
    results.orthogonal.mean_reconstruction_error);
fprintf('配方法平均重构误差: %.2e\n', ...
    results.completing.mean_reconstruction_error);
fprintf('初等变换法平均重构误差: %.2e\n', ...
    results.elementary.mean_reconstruction_error);

% 比较最大误差
fprintf('正交变换法最大重构误差: %.2e\n', ...
    results.orthogonal.max_reconstruction_error);
fprintf('配方法最大重构误差: %.2e\n', ...
    results.completing.max_reconstruction_error);
fprintf('初等变换法最大重构误差: %.2e\n', ...
    results.elementary.max_reconstruction_error);
```

### 考研案例结果解读

**案例数据**:
- 每个案例包含矩阵、描述、题目
- 每种方法的结果包含变换矩阵、对角矩阵、时间、误差

**解读要点**:
1. 比较不同方法的计算时间
2. 比较不同方法的计算精度
3. 根据题目要求选择最优方法

**示例解读**:
```matlab
results = exam_case_analysis();

% 查看案例1的详细结果
case1 = results.cases{1};
fprintf('案例1: %s\n', case1.description);
fprintf('题目: %s\n', case1.question);

% 比较三种方法
fprintf('正交变换法: 时间=%.6fs, 误差=%.2e\n', ...
    case1.orthogonal.time, case1.orthogonal.error);
fprintf('配方法: 时间=%.6fs, 误差=%.2e\n', ...
    case1.completing.time, case1.completing.error);
fprintf('初等变换法: 时间=%.6fs, 误差=%.2e\n', ...
    case1.elementary.time, case1.elementary.error);
```

## 常见问题

### Q1: 运行时出现"矩阵必须是实对称矩阵"错误

**原因**: 输入矩阵不对称

**解决方法**:
```matlab
% 检查矩阵是否对称
A = [1, 2; 3, 4];
issymmetric(A)  % 返回false

% 创建对称矩阵
A = [1, 2; 2, 4];
issymmetric(A)  % 返回true

% 或者将非对称矩阵对称化
A = (A + A') / 2;
```

### Q2: 计算时间过长

**原因**: 矩阵阶数过高或重复次数过多

**解决方法**:
```matlab
% 减小矩阵大小
results = efficiency_comparison([5, 10, 20], 5);

% 减少重复次数
results = efficiency_comparison([5, 10, 20, 50], 3);
```

### Q3: 内存不足

**原因**: 矩阵过大或同时运行多个实验

**解决方法**:
```matlab
% 清理工作空间
clear all;

% 减小矩阵大小
results = efficiency_comparison([5, 10], 5);

% 分批运行实验
% 先运行效率对比
efficiency_results = efficiency_comparison([5, 10], 5);
clear results;

% 再运行精度对比
precision_results = precision_comparison();
```

### Q4: 图形窗口不显示

**原因**: 图形窗口被关闭或MATLAB图形系统问题

**解决方法**:
```matlab
% 重新打开图形窗口
close all;
figure;

% 检查图形系统
get(0, 'ScreenSize')

% 重新运行可视化
visualize_quadratic_transformation(A, 'orthogonal');
```

### Q5: 结果与预期不符

**原因**: 数值精度问题或方法选择不当

**解决方法**:
```matlab
% 检查数值精度
format long;
disp(A);

% 使用更高精度
% (需要符号计算工具箱)
A_sym = sym(A);
[V_sym, D_sym] = eig(A_sym);

% 检查方法选择
[C, D, info] = quadratic_standardization(A, 'orthogonal');
disp(info);
```

## 进阶使用

### 1. 自定义测试案例

```matlab
% 创建自定义测试案例
test_cases = [];

% 案例1: 特殊结构矩阵
A1 = toeplitz([1, 2, 3, 4]);
test_cases = [test_cases; struct('matrix', A1, 'description', 'Toeplitz矩阵')];

% 案例2: 稀疏矩阵
A2 = sparse(100, 100);
A2(1:10, 1:10) = rand(10);
A2 = A2 + A2';
test_cases = [test_cases; struct('matrix', full(A2), 'description', '稀疏矩阵')];

% 案例3: 条件数大的矩阵
A3 = hilb(10);
test_cases = [test_cases; struct('matrix', A3, 'description', 'Hilbert矩阵')];

% 运行精度对比
results = precision_comparison(test_cases);
```

### 2. 批量处理矩阵

```matlab
% 生成多个测试矩阵
num_matrices = 10;
matrix_size = 5;
matrices = cell(num_matrices, 1);

for i = 1:num_matrices
    A = randn(matrix_size);
    A = (A + A') / 2;
    matrices{i} = A;
end

% 批量处理
results = cell(num_matrices, 1);
for i = 1:num_matrices
    [Q, D] = orthogonal_diagonalization(matrices{i});
    results{i}.Q = Q;
    results{i}.D = D;
    results{i}.error = norm(matrices{i} - Q*D*Q', 'fro') / norm(matrices{i}, 'fro');
end

% 汇总结果
errors = cellfun(@(x) x.error, results);
fprintf('平均误差: %.2e\n', mean(errors));
fprintf('最大误差: %.2e\n', max(errors));
```

### 3. 性能优化

```matlab
% 使用稀疏矩阵
A = sparse(randn(100));
A = (A + A') / 2;

% 使用并行计算
if isempty(gcp('nocreate'))
    parpool;
end

parfor i = 1:10
    A = randn(50);
    A = (A + A') / 2;
    [Q, D] = orthogonal_diagonalization(A);
    results{i} = norm(A - Q*D*Q', 'fro');
end
```

### 4. 结果导出

```matlab
% 导出到Excel
results = efficiency_comparison([5, 10, 20], 5);
data = [results.matrix_sizes', ...
        results.orthogonal.mean_times', ...
        results.completing.mean_times', ...
        results.elementary.mean_times'];
writematrix(data, 'efficiency_results.xlsx', 'Sheet', 'Results');

% 导出到CSV
writematrix(data, 'efficiency_results.csv');

% 导出到文本文件
fid = fopen('results.txt', 'w');
fprintf(fid, '效率对比结果\n');
fprintf(fid, '矩阵大小\t正交变换法\t配方法\t初等变换法\n');
for i = 1:length(results.matrix_sizes)
    fprintf(fid, '%d\t%.6f\t%.6f\t%.6f\n', ...
        results.matrix_sizes(i), ...
        results.orthogonal.mean_times(i), ...
        results.completing.mean_times(i), ...
        results.elementary.mean_times(i));
end
fclose(fid);
```

### 5. 自动化报告生成

```matlab
% 运行所有实验
main_experiment;

% 生成报告
report = sprintf('实对称矩阵对角化方法对比分析报告\n');
report = [report, sprintf('=====================================\n\n')];

% 添加效率结果
report = [report, sprintf('效率对比结果:\n')];
report = [report, sprintf('正交变换法平均时间: %.6f秒\n', ...
    mean(efficiency_results.orthogonal.mean_times))];
report = [report, sprintf('配方法平均时间: %.6f秒\n', ...
    mean(efficiency_results.completing.mean_times))];
report = [report, sprintf('初等变换法平均时间: %.6f秒\n\n', ...
    mean(efficiency_results.elementary.mean_times))];

% 添加精度结果
report = [report, sprintf('精度对比结果:\n')];
report = [report, sprintf('正交变换法平均误差: %.2e\n', ...
    precision_results.orthogonal.mean_reconstruction_error)];
report = [report, sprintf('配方法平均误差: %.2e\n', ...
    precision_results.completing.mean_reconstruction_error)];
report = [report, sprintf('初等变换法平均误差: %.2e\n', ...
    precision_results.elementary.mean_reconstruction_error)];

% 保存报告
fid = fopen('auto_report.txt', 'w');
fprintf(fid, '%s', report);
fclose(fid);

disp(report);
```

---

**文档版本**: 1.0
**最后更新**: 2026年3月15日
**作者**: 项目开发团队