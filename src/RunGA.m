function out = RunGA(problem, params)
% RUNGA  Real coded genetic algorithm.
%
%   out = RunGA(problem, params)
%
%   problem.CostFunction  handle, cost of a row vector of decision variables
%   problem.nVar          number of decision variables
%   problem.VarMin        lower bound (1 x nVar)
%   problem.VarMax        upper bound (1 x nVar)
%
%   params.MaxIt  maximum number of iterations
%   params.nPop   population size
%   params.beta   selection pressure (roulette wheel on exp(-beta*cost/mean))
%   params.pC     offspring ratio, number of children = pC * nPop
%   params.gamma  crossover step size (uniform arithmetic crossover)
%   params.mu     mutation rate (probability that a gene is mutated)
%   params.sigma  mutation step size (standard deviation of the Gaussian)
%
%   out.pop       final sorted population
%   out.bestsol   best individual found, with fields Position, Cost and
%                 PositionSmoothMoving (5 point moving average of Position)
%   out.bestcost  best cost per iteration
%
%   Operators: roulette wheel selection, uniform arithmetic crossover on a
%   continuous domain, Gaussian mutation, merge with the parents, sort by
%   cost and truncate to nPop (elimination of the worst individuals).
%
%   The GA skeleton follows the Yarpiz "Practical Genetic Algorithms in
%   Python and MATLAB" template (M. Kalami Heris, 2020).

    % Problem
    CostFunction = problem.CostFunction;
    nVar    = problem.nVar;
    VarSize = [1, nVar];
    VarMin  = problem.VarMin;
    VarMax  = problem.VarMax;

    % Parameters
    MaxIt = params.MaxIt;
    nPop  = params.nPop;
    beta  = params.beta;
    pC    = params.pC;
    nC    = round(pC*nPop/2)*2;    % number of children, always even
    gamma = params.gamma;
    mu    = params.mu;
    sigma = params.sigma;

    % Template for empty individuals
    empty_individual.Position = [];
    empty_individual.Cost = [];

    % Best solution ever found
    bestsol.Cost = inf;

    % Initialization: random velocity profiles between the bounds
    pop = repmat(empty_individual, nPop, 1);
    for i = 1:nPop

        pop(i).Position = VarMin + (VarMax - VarMin).*rand(VarSize);

        pop(i).Cost = CostFunction(pop(i).Position);

        if pop(i).Cost < bestsol.Cost
            bestsol = pop(i);
        end

    end

    % Best cost of each iteration
    bestcost = nan(MaxIt, 1);

    % Main loop
    for it = 1:MaxIt

        % Selection probabilities
        c = [pop.Cost];
        avgc = mean(c);
        if avgc ~= 0
            c = c/avgc;
        end
        probs = exp(-beta*c);

        % Crossover
        popc = repmat(empty_individual, nC/2, 2);
        for k = 1:nC/2

            p1 = pop(RouletteWheelSelection(probs));
            p2 = pop(RouletteWheelSelection(probs));

            [popc(k, 1).Position, popc(k, 2).Position] = ...
                UniformCrossover(p1.Position, p2.Position, gamma);

        end

        % Convert the children to a single column
        popc = popc(:);

        % Mutation, bound check and evaluation
        for l = 1:nC

            popc(l).Position = Mutate(popc(l).Position, mu, sigma);

            popc(l).Position = max(popc(l).Position, VarMin);
            popc(l).Position = min(popc(l).Position, VarMax);

            popc(l).Cost = CostFunction(popc(l).Position);

            if popc(l).Cost < bestsol.Cost
                bestsol = popc(l);
            end

        end

        % Merge parents and children, sort by cost, keep the best nPop
        pop = SortPopulation([pop; popc]);
        pop = pop(1:nPop);

        bestcost(it) = bestsol.Cost;

        disp(['Iteration ' num2str(it) ': Best Cost = ' num2str(bestcost(it))]);

    end

    % Results
    out.pop = pop;
    out.bestsol = bestsol;
    out.bestcost = bestcost;
    disp(['Best Cost = ' num2str(out.bestsol.Cost)]);

    % Smoothed version of the best profile (5 point moving average)
    out.bestsol.PositionSmoothMoving = MovingAverage(out.bestsol.Position, 5);
    disp(['Smooth Best Cost = ' num2str(CostFunction(out.bestsol.PositionSmoothMoving))]);

end
