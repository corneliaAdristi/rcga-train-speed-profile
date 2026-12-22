function ub = declare_ub()
% DECLARE_UB  Upper bound of the velocity at every time step.
%
%   ub = declare_ub()
%
%   Builds the fastest feasible envelope: maximum acceleration from
%   standstill at the start, maximum speed in the middle and maximum
%   deceleration down to standstill at the end (a trapezoid in time).
%   The first and last values stay 0 so that every candidate profile
%   starts and ends at a station.

[~, ~, ~, ~, ~, maccel, mdecel, max_speed] = TrainParameter();
[T, nVar, delta_t, ~] = TimeParameter();

time_max_accel = max_speed/maccel;      % time needed to reach max speed (s)
time_max_decel = max_speed/(-mdecel);   % time needed to stop from max speed (s)
t_av = time_max_accel;                  % end of the acceleration phase (s)
t_vc = T - time_max_decel;              % start of the braking phase (s)

ub = zeros(1, nVar);

% Braking envelope, built backwards from the last step (v = 0 at t = T)
k = nVar;
for j = T:-delta_t:t_vc
    ub(k-1) = ub(k) - mdecel*delta_t;
    k = k - 1;
end

% Acceleration envelope, built forwards from the first step (v = 0 at t = 0)
k = 1;
for j = 0:delta_t:t_av
    ub(k+1) = ub(k) + maccel*delta_t;
    k = k + 1;
end

% Cruising phase: cap everything at the maximum speed
for p = 2:nVar-1
    if ub(p) > max_speed || ub(p) == 0
        ub(p) = max_speed;
    end
end

end
