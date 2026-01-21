clear all; close all
load TTTmeas

testIDs = [1 2 3];                % pick the 3 tests
nTests  = numel(testIDs);

Fz_vals = zeros(1,nTests);        % vertical load for each test
mu_vals = zeros(1,nTests);        % friction coefficient for each test

for i = 1:nTests
    k   = testIDs(i);

    a   = FMtest(k).alpha;        % slip angle [rad]
    Fy  = FMtest(k).Fy;           % lateral force [N]
    Fz  = FMtest(k).Fz;           % vertical load [N]
    gam = FMtest(k).gamma;        % inclination angle [rad]

    % ---- zero camber & positive slip ----
    if isscalar(gam), gam = gam*ones(size(a)); end
    idx = (abs(gam) < deg2rad(0.1)) & (a > 0);

    a_sel  = a(idx);
    Fy_sel = Fy(idx);

    if isscalar(Fz)
        Fz_sel = Fz * ones(size(Fy_sel));
    else
        Fz_sel = Fz(idx);
    end

    mu_sel = Fy_sel ./ Fz_sel;     % μ_y = F_y/F_z

    % pick the PEAK μ_y for that test
    mu_vals(i) = max(mu_sel);
    Fz_vals(i) = mean(Fz_sel);    % average vertical load
end

% plot arrays
Fz_plot = Fz_vals;
mu_plot = mu_vals;

% ---- plot ----
figure; hold on; grid on
plot(Fz_plot, mu_plot, 'ko', 'LineWidth',1.5,'MarkerSize',6,'Color','g')

xlabel('Vertical load F_z [N]')
ylabel('Friction coefficient \mu_y = F_y / F_z')
title('Friction coefficient vs vertical load (\gamma \approx 0)')

% ---- best-fit line using polyfit ----
p = polyfit(Fz_plot, mu_plot, 1);              % linear fit: μ = p1*Fz + p2

% find x-axis intercept (where μ = 0)
x_intercept = -p(2) / p(1);

% choose x-range: include 0, the intercept, and data max
x_min = min([0, x_intercept]);                 % in case intercept < 0
x_max = max(Fz_plot) * 1.05;

Fz_fit = linspace(x_min, x_max, 200);
mu_fit = polyval(p, Fz_fit);

plot(Fz_fit, mu_fit, '--r', 'LineWidth',1.5)
legend('Data points','Best-fit line','Location','best')

% ---- axis limits ----
xlim([x_min, x_max])
ylim([0.8, max(mu_plot)*1.05])
