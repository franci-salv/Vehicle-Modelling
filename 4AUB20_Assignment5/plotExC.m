clear; clc;
load('Circular_test.mat');   % brings 'unloaded', 'loaded' into workspace

% Inspect if unsure:
% whos
% fieldnames(unloaded), fieldnames(loaded)
mass_unload_front = unloaded.m_front ; %kg
mass_unload_rear = unloaded.m_rear;
mass_load_front = loaded.m_front;
mass_load_rear = loaded.m_rear;
i = 18.1;
g = 9.81;
a_unloaded = 1.004;
b_unloaded = 1.506;
a_loaded = 1.2782;
b_loaded = 1.2318;

rho = 100;
l = 2.51;
% Read signals directly (no FIND):
ay_unloaded     = unloaded.ay;   % [m/s^2]
delta_h_unloaded= unloaded.delta_h;   % hand-wheel angle [rad] (name might be 'dh' or 'delta_h')
delta_wheel_unloaded = delta_h_unloaded./i;

%b_unload = l - (l*mass_unload_rear)/(mass_unload_front+mass_unload_rear) ;
%a_unload = (l*mass_unload_rear)/(mass_unload_front+mass_unload_rear);

%delta = l/rho * (mass_unload_rear+mass_load_front)*ay_unloaded/(l) *(b_unload/) ;

% If your file uses 'delta_h' instead of 'dh', swap the field name accordingly:
% delta_h_unloaded = unloaded.delta_h;  delta_h_loaded = loaded.delta_h;
figure(1)
y = (delta_wheel_unloaded);
x = (ay_unloaded);
ylim([0 0.1]);             
plot(x,y,'o')
yline(l/rho,'--','\delta_{kin}');
xlabel('a_y  [m/s^2]')
ylabel('\delta  [rad]')    % or '\delta [deg]'
title('wheel steering angle vs Lateral Acceleration UNLOADED')



%loaded bs
ay_loaded     = loaded.ay;   % [m/s^2]
delta_h_loaded= loaded.delta_h;   % hand-wheel angle [rad] (name might be 'dh' or 'delta_h')
delta_wheel_loaded = delta_h_loaded./i;

%b_unload = l - (l*mass_unload_rear)/(mass_unload_front+mass_unload_rear) ;
%a_unload = (l*mass_unload_rear)/(mass_unload_front+mass_unload_rear);

%delta = l/rho * (mass_unload_rear+mass_load_front)*ay_unloaded/(l) *(b_unload/) ;

% If your file uses 'delta_h' instead of 'dh', swap the field name accordingly:
% delta_h_unloaded = unloaded.delta_h;  delta_h_loaded = loaded.delta_h;
figure(2)
y = delta_wheel_loaded;
x = ay_loaded;
plot(x, y,'o')
ylim([0 0.07])                % <-- use square brackets
yline(l/rho, '--', '\delta_{kin}');
xlabel('a_y  [m/s^2]')
ylabel('\delta [rad]')
title('wheel steering angle vs Lateral Acceleration LOADED')



%exercise d) finding the efficiency found the fucking formula praise the
%lord

% eta = (g/a_y)*(delta- l/rho)

idx = find(ay_unloaded <= 5);       % indices where a_y ≤ 5 m/s²
ay_sel      = ay_unloaded(idx);     % selected a_y values
delta_h_sel   = delta_h_unloaded(idx);% corresponding δ_h values
delta_sel = delta_h_sel/i;

eta_unloaded = (g./ay_sel).*(delta_sel- l./rho);

%loaded scenario

idx = find(ay_loaded <= 5);       % indices where a_y ≤ 5 m/s²
ay_sel_loaded     = ay_loaded(idx);     % selected a_y values
delta_h_sel   = delta_h_loaded(idx);% corresponding δ_h values
delta_sel_loaded = delta_h_sel/i;

eta_loaded = (g./ay_sel_loaded).*(delta_sel_loaded- l./rho);

disp (eta_unloaded)


% e) plot /beta as a function of ay

%unloaded scenario

beta_kin_unloaded = -0.01506; %rad

beta_dyn = unloaded.beta;
%ay is already defined 
figure(3)

plot(ay_unloaded, beta_dyn,'o' )
yline(beta_kin_unloaded, '--', '\beta_{kin}');
xlabel('a_y  [m/s^2]')
ylabel('\beta [rad]')
title('side slip angle vs Lateral Acceleration LOADED')

beta_kin_loaded = -0.012318 ;

figure(4)
beta_dyn_loaded = loaded.beta;
plot(ay_loaded, beta_dyn_loaded,'o' )
yline(beta_kin_loaded, '--', '\beta_{kin}');
xlabel('a_y  [m/s^2]')
ylabel('\beta [rad]')
title('side slip angle vs Lateral Acceleration LOADED')

% f) plot Fy1 & Fy2

Fy1_unload = (b_unloaded*(mass_unload_rear+mass_unload_front)*ay_unloaded)/l;
Fy2_unload = (a_unloaded*(mass_unload_rear+mass_unload_front)*ay_unloaded)/l;

figure(5)
plot(ay_unloaded, Fy1_unload, ay_unloaded, Fy2_unload)
xlabel('a_y  [m/s^2]')
ylabel('F_y1 and F_y2 [N]')
legend('F_y1','F_y2')
title('Lateral force vs Lateral Acceleration UNLOADED')



Fy1_load = (b_loaded*(mass_load_rear+mass_load_front)*ay_loaded)/l;
Fy2_load = (a_loaded*(mass_load_rear+mass_load_front)*ay_loaded)/l;

figure(6)
plot(ay_loaded, Fy1_load, ay_loaded, Fy2_load)
xlabel('a_y  [m/s^2]')
ylabel('F_y1 and F_y2 [N]')
legend('F_y1','F_y2')
title('Lateral force vs Lateral Acceleration LOADED')


%g) plot the slide slip angles
size(delta_wheel_loaded)
size(beta_dyn)

alpha1_unload = delta_wheel_unloaded + beta_dyn-a_unloaded/rho;
%bro there is some issue idk about with the minus sign there and what the
%fuck bro (maybe delta_wheel_loaded has different size than beta but why
%brother I literally got it out of the database
alpha2_unload = beta_dyn + b_unloaded/rho;

figure(7)
plot(ay_unloaded, alpha1_unload,'o', ay_unloaded, alpha2_unload,'o')
xlabel('a_y  [m/s^2]')
ylabel('\alpha_{1} and \alpha_{2} [radians]')
legend('\alpha_{1}','\alpha_{2}')
title('slide slip angle vs Lateral Acceleration UNLOADED')



alpha1_load = delta_wheel_loaded + beta_dyn_loaded-a_loaded/rho;
alpha2_load = beta_dyn_loaded + b_unloaded/rho;

figure(8)
plot(ay_loaded, alpha1_load,'o', ay_loaded, alpha2_load,'o')
xlabel('a_y  [m/s^2]')
ylabel('\alpha_{1} and \alpha_{2} [radians]')
legend('\alpha_{1}','\alpha_{2}')
title('slide slip angle vs Lateral Acceleration LOADED')



% h) combine the stuff lol make 1 graph with loaded+unloaded alpha1 and Fy1
% stuff and the other one for the other ...


figure(9)
plot(alpha1_unload, Fy1_unload,'o', alpha1_load, Fy1_load,'o')
ylabel('Force  [N]')
xlabel('\alpha_{1} and \alpha_{2} [radians]')
legend('\alpha_{1}*Fy1unloaded','\alpha_{1}*Fy1loaded')
title('slide slip angle 1 vs Lateral force 1')



figure(10)
plot(alpha2_unload, Fy2_unload,'o', alpha2_load, Fy2_load,'o')
ylabel('Force  [N]')
xlabel('\alpha_{1} unloaded and \alpha_{1} loaded [radians]')
legend('\alpha_{1}*Fy1unloaded','\alpha_{1}*Fy1loaded')
title('slide slip angle 1 vs Lateral Acceleration ')


% i) Cornering stiffness using polyfit 2nd degree

p1 = polyfit(alpha1_unload,Fy1_unload,2);
p2 = polyfit(alpha1_load,Fy1_load,2);


%C_a1_unload_val = polyval(C_a1_unload, Fy1_unload);
%C_a1_load_val = polyval(C_a1_load, Fy1_load);
%C_a2_unload_val = polyval(C_a2_unload, Fy2_unload);
%C_a2_load_val = polyval(C_a2_load, Fy2_load);

alpha1_fit_unload = linspace(min(alpha1_unload), max(alpha1_unload), 200);
Fy1_fit_unload = polyval(p1, alpha1_fit_unload);
C_alpha_Fy1_unload = p1(2);   % p = polyfit(alpha, Fy, 2)


alpha1_fit_load = linspace(min(alpha1_load), max(alpha1_load), 200);
Fy1_fit_load = polyval(p2, alpha1_fit_load);
C_alpha_Fy1_load = p2(2);   % p = polyfit(alpha, Fy, 2)


figure(11)
figure; hold on; grid on
plot(alpha1_unload, Fy1_unload, 'o', 'DisplayName','UNLOADED 1 ')
plot(alpha1_load, Fy1_load,'o', 'DisplayName','LOADED 1')
plot(alpha1_fit_unload, Fy1_fit_unload, 'LineWidth',1.5, 'DisplayName','UNLOADED fit')
plot(alpha1_fit_load, Fy1_fit_load, 'LineWidth',1.5, 'DisplayName','LOADED fit')

xlabel('\alpha [rad]'); ylabel('F_y [N]')
title('Front Unloaded: F_y vs \alpha')
legend show
hold off

%fit number 2

p3 = polyfit(alpha2_unload,Fy2_unload,2);
p4 = polyfit(alpha2_load,Fy2_load,2);

alpha2_fit_unload = linspace(min(alpha2_unload), max(alpha2_unload), 200);
Fy2_fit_unload = polyval(p3, alpha2_fit_unload);
C_alpha_Fy2_unload = p3(2);   % p = polyfit(alpha, Fy, 2)


alpha2_fit_load = linspace(min(alpha2_load), max(alpha2_load), 200);
Fy2_fit_load = polyval(p4, alpha2_fit_load);
C_alpha_Fy2_load = p4(2);   % p = polyfit(alpha, Fy, 2)


figure(12)
figure; hold on; grid on
plot(alpha2_unload, Fy2_unload, 'o', 'DisplayName','UNLOADED 1 ')
plot(alpha2_load, Fy2_load,'o', 'DisplayName','LOADED 1')
plot(alpha2_fit_unload, Fy2_fit_unload, 'LineWidth',1.5, 'DisplayName','UNLOADED fit')
plot(alpha2_fit_load, Fy2_fit_load, 'LineWidth',1.5, 'DisplayName','LOADED fit')

xlabel('\alpha [rad]'); ylabel('F_y [N]')
title('Front Unloaded: F_y vs \alpha')
legend show
hold off

fprintf('C_\\alpha_1_unloaded = %.2f N/rad\nC_\\alpha_1_loaded   = %.2f N/rad\nC_\\alpha_2_unloaded = %.2f N/rad\nC_\\alpha_2_loaded   = %.2f N/rad\n', ...
    C_alpha_Fy1_unload, C_alpha_Fy1_load, C_alpha_Fy2_unload, C_alpha_Fy2_load);

% j) find me the steering compliance which is n/k 

% this formula exists psi/F_y = n/k 
%then since we don't know psi we go to this formula 
% F_y = C_fa*a_axle/(1+(C_{fa}*n)/k)

nOverk_unloaded = (1/C_alpha_Fy1_unload-1/C_alpha_Fy2_unload)*180*1000/pi;
nOverk_loaded = (1/C_alpha_Fy1_load-1/C_alpha_Fy2_load)*180*1000/pi;



disp (nOverk_unloaded)
disp (nOverk_loaded)


