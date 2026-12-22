% main.m
% Real Coded Genetic Algorithm (RCGA) for energy-efficient electric train
% speed profile optimization.
%
% Bachelor thesis, Department of Electrical Engineering, Universitas
% Indonesia (2023). Author: Cornelia Adristi. Advisor: Dr. Abdul Halim, M.Eng.
%
% Run this script from the src/ folder. Requires MATLAB R2019a or newer
% (writematrix). No toolboxes are needed.

clc;
clear;
close all;

%% Problem definition
[T, nVar, ~, targetDistance] = TimeParameter();

problem.CostFunction = @(x) EnergyCalc(x);   % objective: traction energy (kJ)
problem.nVar   = nVar;                       % one velocity value per time step
problem.VarMin = zeros(1, nVar);             % lower bound: standstill
problem.VarMax = declare_ub();               % upper bound: max accel/decel envelope

%% GA parameters (final combination, thesis Section 4.3.6)
params.MaxIt = 5000;    % maximum number of iterations
params.nPop  = 3000;    % population size
params.beta  = 1;       % selection pressure of the roulette wheel
params.pC    = 1;       % offspring ratio (number of children / population)
params.gamma = 0.01;    % crossover step size
params.mu    = 0.07;    % mutation rate
params.sigma = 0.01;    % mutation step size (m/s)

% rng(1);               % uncomment for a reproducible run

%% Run GA
out = RunGA(problem, params);

%% Evaluate the best solution
v       = out.bestsol.Position;
vSmooth = out.bestsol.PositionSmoothMoving;
t_axis  = linspace(0, T, nVar);

[E, travelTime, travelDistance]  = EnergyCalc(v);
[Es, ~, travelDistanceSmooth]    = EnergyCalc(vSmooth);

fprintf('\n===== Best solution =====\n');
fprintf('Travel time        : %.0f s (schedule %.0f s)\n', travelTime, T);
fprintf('Travel distance    : %.2f m (target %.0f m)\n', travelDistance, targetDistance);
fprintf('Average speed      : %.2f m/s\n', mean(v));
fprintf('Energy             : %.2f kJ\n', E);
fprintf('Energy (smoothed)  : %.2f kJ (distance %.2f m)\n', Es, travelDistanceSmooth);

%% Plots
figure(1);
semilogy(out.bestcost, 'LineWidth', 2);
xlabel('Iterations');
ylabel('Best Cost (kJ)');
title('Convergence');
grid on;

figure(2);
plot(t_axis, v, 'LineWidth', 2);
xlabel('Time (s)');
ylabel('Velocity (m/s)');
title('Optimized speed profile');
grid on;

figure(3);
plot(t_axis, vSmooth, 'LineWidth', 2);
xlabel('Time (s)');
ylabel('Velocity (m/s)');
title('Optimized speed profile (moving average)');
grid on;

%% Save the solution (row 1: raw profile, row 2: smoothed profile)
writematrix(v,       'Solution.xlsx', 'Sheet', 1, 'Range', 'A1');
writematrix(vSmooth, 'Solution.xlsx', 'Sheet', 1, 'Range', 'A2');
