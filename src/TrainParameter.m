function [M, A, B, C, gravity, maccel, mdecel, max_speed, theta] = TrainParameter()
% TRAINPARAMETER  Physical parameters of the train and the track.
%
%   Commuter train of the Tokyo Metro Chiyoda Line, Yoyogi-Uehara to
%   Yoyogi-Koen section (thesis Table 4-1).

tare_mass = 236.3;                      % tare mass (ton)
rot_allow = 0.1;                        % rotary allowance (rotating mass factor)
pass_load = 0;                          % passenger load (ton)
M = tare_mass*(1 + rot_allow) + pass_load;  % effective mass (ton)

A = 1.8;                                % Davis coefficient A (kN)
B = 0.05;                               % Davis coefficient B (kN/(m/s))
C = 0.0000235;                          % Davis coefficient C (kN/(m/s)^2)

gravity = 9.8;                          % gravitational acceleration (m/s^2)
theta   = 0;                            % track gradient angle (rad), flat track

maccel    = 0.92;                       % maximum acceleration (m/s^2)
mdecel    = -1;                         % maximum deceleration (m/s^2)
max_speed = 25;                         % maximum speed (m/s)

end
