function [Energy] = EnergyCalc(x)

[M, ~, ~, ~, ~, ~, ~, ~] = TrainParameter();
[~, ~, delta_t, ~] = TimeParameter();

[numRows,numCols] = size(x);

Energy = zeros(numRows, 1);
Time = zeros(numRows, 1);
Distance = zeros(numRows, 1);

%Ftract = m*a + resist
for i = 1:numRows
    E_now = 0;
    s_now = 0;
    t_now = 0;
    Ew_now = 0;
    for j = 1:numCols
        if j == numCols
            a = 0;
        else
            a = (x(i,j+1) - x(i,j))/delta_t;
        end
        [F_resist, a_coasting] = Resistance(x(i,j));
        if a >= 0    % ACCELERATION & CRUISING
            E_now = E_now + ((M*a) + F_resist)*x(i,j)*delta_t;
            s_now = s_now + (x(i,j)*delta_t);
            t_now = t_now + delta_t; 
        
        elseif round(a,5) == round(-a_coasting,5)  %COASTING
            E_now = E_now + 0;
            s_now = s_now + (x(i,j)*delta_t);
            t_now = t_now + delta_t;
        else
            Brake = (-F_resist) - (M*a);
            Ew_now = Ew_now +  Brake*x(i,j)*delta_t;
            s_now = s_now + (x(i,j)*delta_t);
            t_now = t_now + delta_t;
        end
    end
    
    Energy(i,1) = (E_now + Ew_now);
    Time(i,1) = t_now;
    Distance(i,1) = s_now;
end

