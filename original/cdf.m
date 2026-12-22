a=readmatrix('myFile.xlsx','Range','A11:DP11');
x=cdfplot(a);
x.LineWidth=1.5;
hold on
b=readmatrix('myFile.xlsx','Range','A9:CV9');
y=cdfplot(b);
y.LineWidth=1.5;
c=readmatrix('myFile.xlsx','Range','A8:BH8');
z=cdfplot(c);
z.LineWidth=1.5;
% d=readmatrix('myFile.xlsx','Range','A4:DP4');
% xx=cdfplot(d);
% xx.LineWidth=1.5;
% e=readmatrix('myFile.xlsx','Range','A5:DP5');
% yy=cdfplot(e);
% yy.LineWidth=1.5;
legend('Percobaan 1','Percobaan 2', 'Percobaan 3');
ylabel('Probability');
xlabel('Velocity (m/s)');
grid on
hold off

