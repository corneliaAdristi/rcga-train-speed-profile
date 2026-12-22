function [y1, y2] = UniformCrossover(x1, x2, gamma)
% UNIFORMCROSSOVER  Uniform arithmetic crossover on a continuous domain.
%
%   [y1, y2] = UniformCrossover(x1, x2, gamma)
%
%   For each gene alpha ~ U(-gamma, 1+gamma), so the children lie on the
%   segment between the parents, extended by gamma on both sides:
%       y1 = alpha.*x1 + (1-alpha).*x2
%       y2 = alpha.*x2 + (1-alpha).*x1

    alpha = -gamma + (1 + 2*gamma).*rand(size(x1));

    y1 = alpha.*x1 + (1-alpha).*x2;
    y2 = alpha.*x2 + (1-alpha).*x1;

end
