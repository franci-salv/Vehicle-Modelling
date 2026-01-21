clear all
close all

%load the Tire Test Trailer measurement data, this data consist of 9
%different tests, performed for various vertical loads and inclination
%angles
load TTTmeas

figure
% plot Fy as function of alpha for the first measurment (FMtest(1))
plot(FMtest(1).alpha*180/pi,FMtest(1).Fy,'o-')
xlabel('side slip angle \alpha [deg.]')
ylabel('lateral force F_y [N]')
grid


% find the relevant data points
Lin_range = 1; % Fill in your own value here, value in degrees
idx = find(abs([FMtest(2).alpha*180/pi]) <= Lin_range);

% fit the polynomial 
pol_deg = 1; % Choose your own polynomial fit degree here
pfy = polyfit(FMtest(2).alpha(idx),FMtest(2).Fy(idx),pol_deg);  % linear fit

%cornering stiffness
Cfa = pfy(1);  % Choose correct polyfit coefficient 
% offset for alpha equal to zero
Fy0 = pfy(2);  % Choose correct polyfit coefficient, different from cornering stiffness

% evaluate the fitted function for a range of side slip angles
alpha= [-4:0.1:4]*pi/180;
Fy_linear = polyval(pfy,alpha);



% plot Fy as function of alpha (including linear part)
figure
plot(FMtest(2).alpha*180/pi,FMtest(2).Fy,'o-',alpha*180/pi,Fy_linear) 
xlabel('side slip angle \alpha [deg.]')
ylabel('lateral force F_y [N]')
grid
legend('measurement','linear fit (alpha: -1 to 1 deg.)','Location','NorthWest')
