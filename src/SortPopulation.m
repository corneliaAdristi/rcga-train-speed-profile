function pop = SortPopulation(pop)
% SORTPOPULATION  Sort a population struct array by ascending cost.

    [~, so] = sort([pop.Cost]);
    pop = pop(so);

end
