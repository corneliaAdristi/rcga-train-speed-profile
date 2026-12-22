function [T, nVar, delta_t, distance] = TimeParameter()
% TIMEPARAMETER  Schedule parameters of the optimized trip.
%
%   T         scheduled travel time between the two stations (s)
%   nVar      number of time steps, i.e. number of decision variables
%   delta_t   time step (s)
%   distance  target distance between the two stations (m), used only to
%             report how far the optimized profile travels

T        = 120;             % scheduled travel time (s)
nVar     = 120;             % number of time steps
delta_t  = T/nVar;          % time step (s)
distance = 1100;            % target distance (m)

end
