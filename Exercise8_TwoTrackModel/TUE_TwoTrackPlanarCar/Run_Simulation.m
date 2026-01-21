clear all
close all

% load baseline parameters
TUE_TwoTrackPlanarCar_Parameters

% overrule baseline parameters
d.sim.tmax                 =  7;            % simulation stop time [s]
d.sim.car_anim_on          =   1;            % show vehicle animation during simulation[value: 0 (off) or 1 (on)]
d.sim.path_anim_on         =   1;            % show vehicle path during simulation [value: 0 (off) or 1 (on)]

d.sim.V0                   = 50/3.6;         % forward velocity at start of simulation [m/s]

% steering angle input (handwheel)
d.sim.delta_h.input        = [0  1 2 3  4 5 d.sim.tmax];
d.sim.delta_h.output       = [0  0 1 0 -1 0 0]*80*pi/180;

% accelerator pedal input (range 0 - 1)
d.sim.acc_pedal.input      = [0 d.sim.tmax]; 
d.sim.acc_pedal.output     = [0 0]; 

% braking (prescribed deceleration: negative value [m/s2])
d.sim.ax_des.input         = [0 6  7  d.sim.tmax]; 
d.sim.ax_des.output        = [0 -1 -8 -8]; 

% Note that the cruise control will be engaged when both accelerator pedal
% and desired deceleration are set equal to zero. The reference velocity
% for the cruise control is d.sim.V0!

% execute the simulation
s1=sim('TUE_TwoTrackPlanarCar');


% second simulation...
% modify steering input
d.sim.delta_h.input        = [0  1 2 3  4 5 d.sim.tmax];
d.sim.delta_h.output       = [0  0 1 0 -1 0 0]*160*pi/180;

% execute the simulation
s2=sim('TUE_TwoTrackPlanarCar');

%plot some results...
%Fz first simulation
plot(s1.time,s1.Fz.Data,'LineWidth',2)
xlabel('time [s]')
ylabel('vertical tire force Fz [N]')
legend('1','2','3','4')
grid
saveas(gcf,'plot_Fz_sim1','emf')

figure
% compare path of first and second simulation
plot(s1.xg.Data,s1.yg.Data,s2.xg.Data,s2.yg.Data,'LineWidth',2)
xlabel('x-position [m]')
ylabel('y-position [m]')
legend('sim 1','sim 2')
grid
axis('equal')
saveas(gcf,'plot_path_comparison','emf')
