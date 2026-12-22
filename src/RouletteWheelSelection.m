function i = RouletteWheelSelection(p)
% ROULETTEWHEELSELECTION  Pick an index with probability proportional to p.

    r = rand*sum(p);
    c = cumsum(p);
    i = find(r <= c, 1, 'first');

end
