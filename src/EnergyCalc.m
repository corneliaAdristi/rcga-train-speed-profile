function [Energy, Time, Distance] = EnergyCalc(x)
% ENERGYCALC  Traction energy of velocity profile(s) with a time based single
% train motion model.
%
%   [Energy, Time, Distance] = EnergyCalc(x)
%
%   x         velocity profile(s) in m/s, one row per profile and one column
%             per time step of length delta_t (see TimeParameter)
%   Energy    energy consumed by each profile (kJ)
%   Time      travel time of each profile (s)
%   Distance  travel distance of each profile (m)
%
%   The acceleration between two consecutive steps selects the operating mode:
%     a >  -a_coast   traction (acceleration or cruising)
%                     E = E + (M*a + F_resist) * v * delta_t
%     a == -a_coast   coasting, no traction and no braking energy
%     a <  -a_coast   braking, the braking force is counted as consumed energy
%                     E = E + (-M*a - F_resist) * v * delta_t
%   where a_coast = F_resist/M is the natural deceleration when coasting.
%   In all three cases the increment equals |M*a + F_resist| * v * delta_t.
%
%   Units: M in tons and forces in kN, so M*a + F_resist is in kN and the
%   energy in kJ.

[M, ~, ~, ~, ~, ~, ~, ~] = TrainParameter();
[~, ~, delta_t, ~] = TimeParameter();

[numRows, numCols] = size(x);

Energy   = zeros(numRows, 1);
Time     = zeros(numRows, 1);
Distance = zeros(numRows, 1);

coastTol = 1e-3;                         % tolerance for the coasting mode (m/s^2)

for i = 1:numRows
    E_now = 0;
    s_now = 0;
    t_now = 0;
    for j = 1:numCols
        v = x(i, j);
        if j == numCols
            a = 0;
        else
            a = (x(i, j+1) - v)/delta_t;
        end
        [F_resist, a_coast] = Resistance(v);
        F_tract = M*a + F_resist;        % force demanded from the motors (kN)

        if abs(a + a_coast) <= coastTol      % coasting
            E_now = E_now + 0;
        elseif F_tract >= 0                  % acceleration or cruising
            E_now = E_now + F_tract*v*delta_t;
        else                                 % braking
            E_now = E_now + (-F_tract)*v*delta_t;
        end

        s_now = s_now + v*delta_t;
        t_now = t_now + delta_t;
    end

    Energy(i, 1)   = E_now;
    Time(i, 1)     = t_now;
    Distance(i, 1) = s_now;
end

end
