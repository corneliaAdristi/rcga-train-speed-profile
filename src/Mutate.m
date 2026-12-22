function y = Mutate(x, mu, sigma)
% MUTATE  Gaussian mutation.
%
%   y = Mutate(x, mu, sigma)
%
%   Each gene is mutated with probability mu by adding a normally
%   distributed step with standard deviation sigma.

    flag = (rand(size(x)) < mu);

    y = x;
    r = randn(size(x));
    y(flag) = x(flag) + sigma*r(flag);

end
