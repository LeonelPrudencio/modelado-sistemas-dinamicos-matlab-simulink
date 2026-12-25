function cobweb_plot(mu, x0, axis_limits)
    % Función del mapa discreto (logístico modificado)
    f = @(x, mu) x .* (1 + mu - x); 
    
    % Puntos fijos
    x1_star = 0;       % Punto fijo trivial
    x2_star = mu;      % Punto fijo no trivial
    
    % Configuración de la figura (individual)
    figure;
    set(gcf, 'Position', [100, 100, 500, 300]);  % Tamaño más estándar
    
    hold on;
    
    % Definir rango de x basado en axis_limits
    if nargin == 3 && numel(axis_limits) == 4
        x_range = linspace(axis_limits(1), axis_limits(2), 1000);
        y_min = axis_limits(3);
        y_max = axis_limits(4);
    else
        error('Se requiere el vector axis_limits con 4 elementos [xmin xmax ymin ymax]');
    end
    
    % Dibujar función, diagonal y puntos fijos
    plot(x_range, f(x_range, mu), 'b', 'LineWidth', 1.5, 'DisplayName', 'f(x)');
    plot(x_range, x_range, 'r--', 'LineWidth', 1.5, 'DisplayName', 'y = x');
    
    % Puntos fijos (si están en el rango)
    if x1_star >= min(x_range) && x1_star <= max(x_range)
        plot(x1_star, f(x1_star, mu), 'bo', 'MarkerSize', 8, ...
            'MarkerFaceColor', 'b', 'DisplayName', 'Puntos fijos');
    end
    if x2_star >= min(x_range) && x2_star <= max(x_range)
        plot(x2_star, f(x2_star, mu), 'bo', 'MarkerSize', 8, ...
            'MarkerFaceColor', 'b', 'HandleVisibility', 'off');
    end
    
    % Generar telaraña
    num_iter = 20;
    x_vals = zeros(1, 2*num_iter + 1);
    y_vals = zeros(1, 2*num_iter + 1);
    x_vals(1) = x0;
    y_vals(1) = 0;
    
    for i = 1:num_iter
        x_vals(2*i) = x_vals(2*i - 1);
        y_vals(2*i) = f(x_vals(2*i), mu);
        x_vals(2*i + 1) = y_vals(2*i);
        y_vals(2*i + 1) = y_vals(2*i);
    end
    
    % Dibujar telaraña y punto inicial
    plot(x0, 0, 'ko', 'MarkerSize', 6, ...
        'MarkerFaceColor', 'k', 'DisplayName', 'Punto inicial');
    plot(x_vals, y_vals, 'k-', 'LineWidth', 1, 'DisplayName', 'Telaraña');
    
    % Ajustes del gráfico
    title(sprintf('Diagrama de telaraña para \\mu = %.2f, x_0 = %.2f', mu, x0), ...
          'FontSize', 12, 'FontWeight', 'bold');
    xlabel('x');
    ylabel('f(x)');
    axis equal;
    xlim([axis_limits(1), axis_limits(2)]);
    ylim([axis_limits(3), axis_limits(4)]);
    grid on;
    
    % Leyenda
    legend('Location', 'eastoutside', 'FontSize', 10);
    
    hold off;
end