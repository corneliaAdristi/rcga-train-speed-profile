clc;
clear;
close  all;

%% Problem Definition

problem.CostFunction = @(x) EnergyCalc(x);
problem.nVar = 120;

problem.VarMax = declare_ub();
problem.VarMin = zeros(1, problem.nVar);

%% GA Parameters

params.MaxIt = 5000;
params.nPop = 3000;

params.beta = 1;
params.pC = 1;
params.gamma = 0.01;
params.mu = 0.07;
params.sigma = 0.01;

[T, nVar, delta_t, distance] = TimeParameter();
[M, A, B, C, gravity, maccel, mdecel, max_speed] = TrainParameter();

%% Run GA

out = RunGA(problem, params);

%% SPACE SETTING

out.bestsol.t_axis = linspace(0, T, problem.nVar);

%% Results

figure(1);
% plot(out.bestcost, 'LineWidth', 2);
semilogy(out.bestcost, 'LineWidth', 2);
xlabel('Iterations');
ylabel('Best Cost');
grid on;

figure(2);
plot(out.bestsol.t_axis, out.bestsol.Position, 'LineWidth', 2);
xlabel('Time');
ylabel('Velocity');
grid on;

figure(3);
plot(out.bestsol.t_axis, out.bestsol.PositionSmoothMoving, 'LineWidth', 2);
xlabel('Time');
ylabel('Velocity');
grid on;

writematrix(out.bestsol.Position, 'Solution.xlsx', 'Sheet', 1, 'Range', 'A1');
writematrix(out.bestsol.PositionSmoothMoving, 'Solution.xlsx', 'Sheet', 1, 'Range', 'A2');
