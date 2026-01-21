function []=PlotMagicFormula(MF,Fz_graphs)

inflp_graphs = MF.inflp0;   % use nominal inflation pressure

% varying kappa
kappa = [-1:0.01:1];
Fz    = ones(size(kappa))*Fz_graphs;
alpha = ones(size(kappa))*0;
gamma = ones(size(kappa))*0;
Vx    = ones(size(kappa))*10;
inflp = ones(size(kappa))*inflp_graphs;

[Fx1,Fy1,Mz1]=MFeval(Fz, kappa, alpha, gamma, MF);

gamma = ones(size(alpha))*5*pi/180;
[Fx2,Fy2,Mz2]=MFeval(Fz, kappa, alpha, gamma, MF);

subplot(2,4,1)
plot(kappa,Fx1,kappa,Fx2)
grid
xlabel('\kappa [-]')
ylabel('Fx [N]')
legend('\gamma=0 deg.','\gamma=5 deg.','Location','NorthWest')
title('straight line braking')


% varying side slip angle for different fixed values of gamma (inclination angle)
alpha = [-20:0.01:20]*pi/180;
Fz    = ones(size(alpha))*Fz_graphs;
kappa = ones(size(alpha))*0;
gamma = ones(size(alpha))*0;
Vx    = ones(size(alpha))*10;
inflp = ones(size(alpha))*inflp_graphs;

[Fx1,Fy1,Mz1]=MFeval(Fz, kappa, alpha, gamma, MF);

gamma = ones(size(alpha))*5*pi/180;
[Fx2,Fy2,Mz2]=MFeval(Fz, kappa, alpha, gamma, MF);

subplot(2,4,2)
plot(alpha*180/pi,Fy1,alpha*180/pi,Fy2,'r')
grid
xlabel('\alpha [deg.]')
ylabel('Fy [N]')
legend('\gamma=0 deg.','\gamma=5 deg.','Location','NorthWest')
title('free rolling tyre')

% subplot(2,4,3)
% plot(alpha*180/pi,Mx1,alpha*180/pi,Mx2,'r')
% grid
% xlabel('\alpha [deg.]')
% ylabel('Mx [Nm]')
% legend('\gamma=0 deg.','\gamma=5 deg.','Location','NorthWest')
% title('free rolling tyre')

subplot(2,4,4)
plot(alpha*180/pi,Mz1,alpha*180/pi,Mz2,'r')
grid
xlabel('\alpha [deg.]')
ylabel('Mz [Nm]')
legend('\gamma=0 deg.','\gamma=5 deg.')
title('free rolling tyre')


% varying side slip angle for different fixed values of kappa
alpha = [-20:0.01:20]*pi/180;
Fz    = ones(size(alpha))*Fz_graphs;
kappa = ones(size(alpha))*0;
gamma = ones(size(alpha))*0;
Vx    = ones(size(alpha))*10;
inflp = ones(size(alpha))*inflp_graphs;

[Fx1,Fy1,Mz1]=MFeval(Fz, kappa, alpha, gamma, MF);

kappa = ones(size(alpha))*-0.1;
[Fx2,Fy2,Mz2]=MFeval(Fz, kappa, alpha, gamma, MF);

kappa = ones(size(alpha))*-0.2;
[Fx3,Fy3,Mz3]=MFeval(Fz, kappa, alpha, gamma, MF);

kappa = ones(size(alpha))*-1;
[Fx4,Fy4,Mz4]=MFeval(Fz, kappa, alpha, gamma, MF);

subplot(2,4,6)
plot(alpha*180/pi,Fy1,alpha*180/pi,Fy2,alpha*180/pi,Fy3,alpha*180/pi,Fy4)
grid
xlabel('\alpha [deg.]')
ylabel('Fy [N]')
legend('\kappa=0','\kappa=-0.1','\kappa=-0.2','\kappa=-1','Location','NorthWest')
title('combined slip')


% varying kappa for different fixed values of side slip
kappa=[-1:0.01:1];
Fz    = ones(size(kappa))*Fz_graphs;
alpha = ones(size(kappa))*0;
gamma = ones(size(kappa))*0;
Vx    = ones(size(kappa))*10;
inflp = ones(size(kappa))*inflp_graphs;

[Fx1,Fy1,Mz1]=MFeval(Fz, kappa, alpha, gamma, MF);

alpha=ones(size(kappa))*2*pi/180;
[Fx2,Fy2,Mz2]=MFeval(Fz, kappa, alpha, gamma, MF);

alpha=ones(size(kappa))*4*pi/180;
[Fx3,Fy3,Mz3]=MFeval(Fz, kappa, alpha, gamma, MF);

alpha=ones(size(kappa))*6*pi/180;
[Fx4,Fy4,Mz4]=MFeval(Fz, kappa, alpha, gamma, MF);

alpha=ones(size(kappa))*10*pi/180;
[Fx5,Fy5,Mz5]=MFeval(Fz, kappa, alpha, gamma, MF);

subplot(2,4,5)
plot(kappa,Fx1,kappa,Fx2,kappa,Fx3,kappa,Fx4,kappa,Fx5)
grid
xlabel('\kappa [-]')
ylabel('Fx [N]')
legend('\alpha=0 deg.','\alpha=2 deg.','\alpha=4 deg.','\alpha=6 deg.','\alpha=10 deg.','Location','NorthWest')
title('combined slip')

subplot(2,4,7)
plot(kappa,Fy1,kappa,Fy2,kappa,Fy3,kappa,Fy4,kappa,Fy5)
grid
xlabel('\kappa [-]')
ylabel('Fy [N]')
legend('\alpha=0 deg.','\alpha=2 deg.','\alpha=4 deg.','\alpha=6 deg.','\alpha=10 deg.','Location','NorthWest')
title('combined slip')

subplot(2,4,8)
plot(Fx1,Fy1,Fx2,Fy2,Fx3,Fy3,Fx4,Fy4,Fx5,Fy5)
axis('equal')
grid
xlabel('Fx [N]')
ylabel('Fy [N]')
legend('\alpha=0 deg.','\alpha=2 deg.','\alpha=4 deg.','\alpha=6 deg.','\alpha=10 deg.','Location','SouthWest')
title('combined slip')
