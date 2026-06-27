function visualize_quadratic_transformation(A, method)
    if nargin < 2
        method = 'orthogonal';
    end

    [C, D, method_info] = quadratic_standardization(A, method);

    figure('Position', [100, 100, 1200, 500]);

    subplot(1, 3, 1);
    visualize_quadratic_surface(A, '原始二次型');
    title('原始二次型');

    subplot(1, 3, 2);
    visualize_quadratic_surface(D, '标准形');
    title('标准形');

    subplot(1, 3, 3);
    visualize_transformation_matrix(C);
    title('变换矩阵');

    sgtitle(sprintf('%s\n%s', method_info, ...
        sprintf('矩阵大小: %d×%d', size(A, 1), size(A, 2))));
end

function visualize_quadratic_surface(A, label)
    if size(A, 1) > 3
        visualize_eigenvalues(A, label);
        return;
    end

    n = size(A, 1);
    [X, Y] = meshgrid(linspace(-2, 2, 50));

    if n == 2
        Z = zeros(size(X));
        for i = 1:size(X, 1)
            for j = 1:size(X, 2)
                v = [X(i, j); Y(i, j)];
                Z(i, j) = v' * A * v;
            end
        end
        surf(X, Y, Z);
        xlabel('x1');
        ylabel('x2');
        zlabel('f(x)');
        shading interp;
        colormap(jet);
        colorbar;
    elseif n == 3
        [X, Y, Z] = meshgrid(linspace(-2, 2, 30));
        V = zeros(size(X));
        for i = 1:size(X, 1)
            for j = 1:size(X, 2)
                for k = 1:size(X, 3)
                    v = [X(i, j, k); Y(i, j, k); Z(i, j, k)];
                    V(i, j, k) = v' * A * v;
                end
            end
        end

        p = patch(isosurface(X, Y, Z, V, 1));
        isonormals(X, Y, Z, V, p);
        set(p, 'FaceColor', [0.2 0.6 0.8], 'EdgeColor', 'none');
        axis equal;
        xlabel('x1');
        ylabel('x2');
        zlabel('x3');
        camlight;
        lighting gouraud;
    end
end

function visualize_eigenvalues(A, label)
    eigenvalues = eig(A);

    bar(eigenvalues);
    xlabel('特征值序号');
    ylabel('特征值大小');
    title(sprintf('%s - 特征值分布', label));
    grid on;

    text_str = sprintf('特征值:\n');
    for i = 1:length(eigenvalues)
        text_str = sprintf('%s位%d = %.6f\n', text_str, i, eigenvalues(i));
    end
    text(0.7, 0.5, text_str, 'Units', 'normalized', ...
        'VerticalAlignment', 'middle', 'Interpreter', 'none');
end

function visualize_transformation_matrix(C)
    imagesc(C);
    colorbar;
    xlabel('列');
    ylabel('行');
    colormap(jet);

    n = size(C, 1);
    text_str = sprintf('变换矩阵 C (%d×%d)\n', n, n);

    if norm(C' * C - eye(n), 'fro') < 1e-6
        text_str = [text_str, 'Orthogonal matrix: Yes', char(10)];
    else
        text_str = [text_str, 'Orthogonal matrix: No', char(10)];
    end

    det_C = det(C);
    text_str = sprintf('%s行列式: %.6f', text_str, det_C);

    text(0.1, 0.9, text_str, 'Units', 'normalized', ...
        'VerticalAlignment', 'top', 'Interpreter', 'none');
end


