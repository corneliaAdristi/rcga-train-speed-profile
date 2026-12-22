function [T, nVar, delta_t, distance] = TimeParameter()
T = 120;                                 % Total time based on schedule (second)
nVar = 120;                                 % step/segment distance
delta_t = T/nVar;                           % time step (second)
distance = 1100;                         % target distance (m)
end