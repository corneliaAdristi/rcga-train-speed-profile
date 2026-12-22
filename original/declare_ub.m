function ub = declare_ub ()

[~, ~, ~, ~, ~, maccel, mdecel, max_speed] = TrainParameter();
[T, nVar, delta_t, ~] = TimeParameter();

time_max_decel = (max_speed-0) / (-mdecel); % WITHOUT COASTING
time_max_accel =(max_speed-0) / maccel;

t_av = time_max_accel;
t_vc = T - time_max_decel;

ub = zeros(1, nVar);

for i=1:1
    k = nVar;
    
    for j = T:-delta_t:t_vc      % BRAKING MAX
        ub(i, k-1) = ub(i, k) - (mdecel/delta_t);
        k = k - 1;
    end
    
    k = 1;
    for j = 0:delta_t:t_av         % ACCELERATION MAX
        ub(i, k+1) = ub(i, k) + (maccel/delta_t);
        k = k + 1;
    end
    
    for p = 2:nVar-1
        if ub(i, p) > max_speed || ub(i,p) == 0
            ub(i,p) = max_speed;
        end
    end
    
end


end