function [F_resist, a_coast] = Resistance(v)
% RESISTANCE  Running resistance of the train and its coasting deceleration.
%
%   [F_resist, a_coast] = Resistance(v)
%
%   v         train speed (m/s)
%   F_resist  total running resistance (kN): Davis rolling resistance
%             A + B*v + C*v^2 plus the gradient resistance M*g*sin(theta)
%   a_coast   deceleration when the train coasts, F_resist/M (m/s^2)
%
%   The studied section is flat, so theta = 0 in TrainParameter.

[M, A, B, C, gravity, ~, ~, ~, theta] = TrainParameter();

Frr = A + B*v + C*v^2;          % Davis equation (kN)
Fg  = M*gravity*sin(theta);     % gradient resistance (kN)

F_resist = Frr + Fg;
a_coast  = F_resist/M;

end
