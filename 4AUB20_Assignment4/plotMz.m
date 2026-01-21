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
Lin_range = linspace(-15,15,103); % Fill in your own value here, value in degrees
idx = find(abs([FMtest(1).alpha*180/pi]) <= Lin_range);

% fit the polynomial 
pol_deg = 2; % Choose your own polynomial fit degree here
pfy = polyfit(FMtest(1).alpha(idx),FMtest(1).Mz(idx),pol_deg);  % linear fit

%cornering stiffness
Cfa = pfy(end-1);  % Choose correct polyfit coefficient 
% offset for alpha equal to zero
Mz0 = pfy(end);  % Choose correct polyfit coefficient, different from cornering stiffness

% evaluate the fitted function for a range of side slip angles
alpha= [-4:0.1:4]*pi/180;
Mz_linear = polyval(pfy,alpha);

% plot Fy as function of alpha (including linear part)
figure

xlabel('side slip angle \alpha [deg.]')
ylabel('self aligning moment [Nm]')
grid

%plot( x1, y1,'o-',alpha*180/pi,Fy_linear) 
%with line approximation

hold on 

 



y5 = FMtest(5).Mz;
x5 = FMtest(5).alpha*180/pi;
plot( x5, y5,'-', 'Color','r') 



y8 = FMtest(8).Mz;
x8 = FMtest(8).alpha*180/pi;
plot( x8, y8,'--', 'Color','b') 

y2 = FMtest(2).Mz;
x2 = FMtest(2).alpha*180/pi;
plot( x2, y2,'o-', 'Color','g')

legend( ...
       {'Solid lines -> gamma = -5', ...
        'Dashed lines -> gamma = 5', ...
        'ball lines -> gamma = 0'}, ...
       'Location','northwest')
hold off