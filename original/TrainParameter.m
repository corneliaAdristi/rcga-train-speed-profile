function [M, A, B, C, gravity, maccel, mdecel, max_speed] = TrainParameter()
tare_mass = 236.3;                      % tare mass (ton = 1000 kg)
rot_allow = 0.1;                        % rotary allowance (constant)
pass_load = 0;                          % passengers load (ton)
M = tare_mass*(1+rot_allow)+pass_load;  % effective mass (ton)

A = 1.8;                                % davis coefficient A (kN)
B = 0.05;                               % davis coefficient B (kN/(m/s))
C = 0.0000235;                          % davis coefficient C (kN/(m/s)^2)

gravity = 9.8;                          % gravity acceleration (m/s^2)

maccel = 0.92;                          % maximum acceleration (m/s^2)
mdecel = -1;                            % maximum deceleration normal (m/s^2)
max_speed = 25;                         % maximum speed (m/s)
end