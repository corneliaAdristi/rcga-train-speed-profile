% plot_velocity_cdf.m
% Empirical CDF of the optimized velocity profiles of several runs, read
% from an Excel sheet where each row holds one profile (one value per time
% step). Used for the comparison figures in the thesis.
%
% Requires the Statistics and Machine Learning Toolbox (cdfplot).
% Adjust the file name and the ranges to your own sheet.

a = readmatrix('myFile.xlsx', 'Range', 'A11:DP11');
x = cdfplot(a);
x.LineWidth = 1.5;
hold on
b = readmatrix('myFile.xlsx', 'Range', 'A9:CV9');
y = cdfplot(b);
y.LineWidth = 1.5;
c = readmatrix('myFile.xlsx', 'Range', 'A8:BH8');
z = cdfplot(c);
z.LineWidth = 1.5;
legend('Run 1', 'Run 2', 'Run 3');
ylabel('Probability');
xlabel('Velocity (m/s)');
grid on
hold off
