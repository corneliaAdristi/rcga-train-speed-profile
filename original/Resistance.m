function [F_resist, a_coast] = Resistance(v1)

[M, A, B, C, gravity, ~, ~, ~] = TrainParameter();

Fg = M*gravity*0;               %Fgrad = m_eff *g*sin_teta
%v_avg = (v2-v1)/2;
Frr = A + B*v1 + C*v1^2;
F_resist = Frr + Fg;
a_coast = (F_resist/M);

end