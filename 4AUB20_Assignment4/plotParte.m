clear all; close all
load TTTmeas

testIDs = [1 2 3];                  % pick the 3 tests
nTests  = numel(testIDs);

Fz = zeros(1,nTests);               % vertical loads
C  = zeros(1,nTests);               % cornering stiffness [N/deg]

for i = 1:nTests
    k  = testIDs(i);
    a  = FMtest(k).alpha;           % slip angle [rad]
    Fy = FMtest(k).Fy;              % lateral force [N]

    % pick small ±1° region
    idx = abs(a) <= 5*pi/180;

    % ---- 1st fit: Fy vs slip angle ----
    p_local = polyfit(a(idx), Fy(idx), 1);

    Fz(i) = mean(FMtest(k).Fz);           % avg vertical load
    C(i)  = p_local(1)/ (pi/180);        % slope → Cα [N/deg]
end

% ---- Add the origin to the data ----
Fz_fit = [0, 2000, 4000, 6000];        % include origin
C_fit  = [0, 700, 1211, 1500];         % include origin

% ---- 2nd-order polynomial fit ----
p2 = polyfit(Fz_fit, C_fit, 2);           % quadratic
Fz_plot = linspace(0, max(Fz_fit)*1.1, 200);
C_plot  = polyval(p2, Fz_plot);

% ---- plot ----
figure; hold on; grid on
plot(Fz_fit, C_fit, 'ko','MarkerSize',6,'LineWidth',1.5, 'Color','g')   % the points you gave
plot(Fz_plot, C_plot, '-r','LineWidth',1.5)                % quadratic curve
xlabel('Vertical load F_z [N]')
ylabel('Cornering stiffness C_\alpha [N/deg]')
title('Cornering stiffness vs vertical load (2^{nd}-order fit)')
legend('test points','2^{nd}-order trend line','Location','best')