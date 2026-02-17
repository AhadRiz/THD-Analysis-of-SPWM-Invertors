% Clear workspace and close all figures
clear;
close all;

% Data from the tables
modulation_index = [0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0, 1.1, 1.2, 1.3, 1.4, 1.5];

% THD data for each PWM frequency
THD_5000 = [44.66, 22.00, 13.76, 12.36, 9.60, 8.57, 6.65, 6.33, 5.55, 4.75, 5.87, 8.74, 11.57, 13.76, 16.24];
THD_7500 = [46.92, 25.98, 18.71, 13.65, 6.76, 6.45, 7.05, 6.34, 4.09, 3.49, 6.82, 8.75, 11.21, 13.93, 16.00];
THD_10000 = [27.57, 12.22, 17.16, 7.37, 7.40, 7.15, 6.18, 3.13, 2.96, 2.94, 4.57, 8.37, 10.70, 13.49, 15.67];
THD_15000 = [19.74, 14.01, 9.27, 11.95, 4.06, 9.65, 2.86, 4.38, 4.72, 4.87, 4.39, 7.63, 10.66, 13.29, 15.90];
THD_20000 = [52.45, 8.90, 6.03, 6.12, 7.05, 9.53, 7.73, 2.05, 1.72, 2.99, 4.51, 7.66, 10.58, 13.08, 15.72];

% Normalized fundamental output component data for each PWM frequency
Fundamental_5000 = [34.79, 70.36, 106.1, 140.3, 175.6, 209.8, 245.4, 279.1, 313.6, 349.4, 372.1, 386.5, 396.9, 403.8, 410.6];
Fundamental_7500 = [35.18, 70.09, 104.8, 139.7, 174.9, 211, 245.8, 280.4, 314.2, 350.2, 373.4, 387.3, 396.6, 404.4, 410.3];
Fundamental_10000 = [34.48, 70.33, 105.7, 139.9, 174.9, 209.8, 246.6, 279.9, 314.7, 350.2, 372.6, 386.1, 396.5, 404.3, 410.1];
Fundamental_15000 = [34.97, 69.84, 104.8, 131.2, 175.3, 210.4, 245.4, 280.3, 315, 350.4, 372.5, 386.7, 396.6, 404.1, 410];
Fundamental_20000 = [37.66, 69.66, 105.1, 139.7, 174.9, 207.3, 244.9, 279.8, 314.8, 349.9, 372.7, 386.3, 396.3, 404, 410.5];

% PWM frequencies
frequencies = [5000, 7500, 10000, 15000, 20000];

% Loop through each PWM frequency to create individual plots
for i = 1:length(frequencies)
    figure;
    
    % Extract THD and Fundamental data for the current frequency
    switch i
        case 1
            THD = THD_5000;
            Fundamental = Fundamental_5000;
        case 2
            THD = THD_7500;
            Fundamental = Fundamental_7500;
        case 3
            THD = THD_10000;
            Fundamental = Fundamental_10000;
        case 4
            THD = THD_15000;
            Fundamental = Fundamental_15000;
        case 5
            THD = THD_20000;
            Fundamental = Fundamental_20000;
    end
    
    % Plot THD on the left y-axis (red)
    yyaxis left;
    plot(modulation_index, THD, '-o', 'LineWidth', 1.5, 'MarkerSize', 6, 'Color', [0.8, 0.2, 0.2]);
    ylabel('Total Harmonic Distortion (THD)');
    ylim([0, max(THD)*1.1]);
    
    % Find and mark the lowest THD point
    [min_THD, min_idx] = min(THD);
    min_mod_index = modulation_index(min_idx);
    hold on;
    scatter(min_mod_index, min_THD, 100, 'r', 'filled', 'MarkerEdgeColor', 'k');
    text(min_mod_index, min_THD, sprintf('  Min THD = %.2f at m = %.1f', min_THD, min_mod_index), ...
        'VerticalAlignment', 'bottom', 'FontSize', 9);
    hold off;
    
    % Plot Fundamental Output on the right y-axis (blue)
    yyaxis right;
    plot(modulation_index, Fundamental, '-s', 'LineWidth', 1.5, 'MarkerSize', 6, 'Color', [0.2, 0.4, 0.8]);
    ylabel('Normalized Fundamental Output Component');
    ylim([0, max(Fundamental)*1.1]);
    
    % Add labels, title, and grid
    xlabel('Modulation Index (m)');
    title(sprintf('PWM Frequency = %d Hz', frequencies(i)));
    grid on;
    
    % Add legend
    legend('THD', 'Min THD', 'Fundamental Output', 'Location', 'best');
end