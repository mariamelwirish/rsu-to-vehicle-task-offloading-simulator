d = readmatrix(fullfile('Results', 'deadlines.csv'));
delta = 1/20; Dmax = 50;
meanTheory = 1/delta - Dmax*exp(-delta*Dmax)/(1 - exp(-delta*Dmax));   % 15.53 s

figure('Name', 'Deadline distribution');
histogram(d, 0:1:50, 'Normalization', 'pdf'); hold on;
t = linspace(0, Dmax, 500);
plot(t, delta*exp(-delta*t)/(1 - exp(-delta*Dmax)), 'LineWidth', 2);   % Eq. (6)
hold off; grid on;
xlabel('Initial deadline \Delta (s)'); ylabel('pdf');
legend('Simulated (10^5 samples)', 'Truncated exponential, Eq. (6)');
title(sprintf('Mean: simulated %.2f s vs theory %.2f s', mean(d), meanTheory));
fprintf('mean = %.3f (theory %.3f), max = %.3f, samples >= 49.9: %d\n', ...
        mean(d), meanTheory, max(d), sum(d >= 49.9));
exportgraphics(gca, fullfile('Plots', 'deadlines.png'), 'Resolution', 300);