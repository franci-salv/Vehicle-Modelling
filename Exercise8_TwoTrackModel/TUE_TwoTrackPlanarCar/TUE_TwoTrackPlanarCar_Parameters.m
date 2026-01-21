% definition of the vehicle model parameters in structure d
d=[];

%chassis
d.chassis.wheelbase        =    2.6;        % distance between front and rear axle [m]
d.chassis.mass             = 1500;          % total vehicle mass [kg]
d.chassis.hcg              =    0.60;       % CG height above ground [m]
d.chassis.massdistr        =    0.60;       % fraction of vehicle mass carried by front axle [m]
d.chassis.rolldistr        =    0.65;       % fraction of roll moment taken by front axle [-]
d.chassis.aero.A           =    2.2;        % frontal area [m2]
d.chassis.aero.Cd          =    0.3;        % aerodynamic drag coefficient [-]
d.chassis.aero.rho         =    1.225;      % air density [kg/m3]

d.chassis.front.steerratio =   20;          % ratio between handwheel and front wheels, i_s [-]
d.chassis.front.trackwidth =    1.5;        % front axle track width [m]
d.chassis.rear.trackwidth  =    1.5;        % rear axle track width [m] 
d.chassis.front.camber     =    0*pi/180;   % front axle camber setting [rad]
d.chassis.rear.camber      =    0*pi/180;   % rear axle camber setting [rad]
d.chassis.front.toe_in     =    0*pi/180;   % front axle toe-in setting [rad] 
d.chassis.rear.toe_in      =    0*pi/180;   % rear axle toe-in setting [rad] 

%powertrain
d.engine.power             = 100e3;         % engine power [W]
d.engine.max_wheel_torque  = 1500;          % max torque applied to an individual wheel [Nm]
d.engine.braking           =    0;          % fraction of max. torque to be [-]

% tires
% use same tires front and rear
load TNOcar205_60R15_MFparameters 
% Note: field MF will be created when loading the parameters!
d.chassis.front.MF         = MF; 
d.chassis.rear.MF          = MF;
% use nominal inflation pressure
d.chassis.front.tire_inflp = d.chassis.front.MF.inflp0;  
d.chassis.rear.tire_inflp  = d.chassis.rear.MF.inflp0;
% reduced front tire cornering stiffness to account for steering system flexibility
d.chassis.front.MF.scaling.lKy = 0.8;
clear MF

% simulation settings
d.sim.tmax                 =  10;            % simulation stop time [s]
d.sim.fs                   = 100;            % sample frequency of signals [Hz]
d.sim.car_anim_on          =   0;            % show vehicle animation during simulation[value: 0 (off) or 1 (on)]
d.sim.path_anim_on         =   0;            % show vehicle path during simulation [value: 0 (off) or 1 (on)]

% conditions
d.sim.V0                   = 100/3.6;        % forward velocity at start of simulation [m/s]

%steering angle input (handwheel)
d.sim.delta_h.input        = [0 d.sim.tmax];
d.sim.delta_h.output       = [0 0];

%accelerator pedal input (range 0 - 1)
d.sim.acc_pedal.input      = [0 d.sim.tmax]; 
d.sim.acc_pedal.output     = [0 0]; 

%braking (prescribed deceleration: negative value [m/s2])
d.sim.ax_des.input         = [0 d.sim.tmax]; 
d.sim.ax_des.output        = [0 0]; 



