% Define the acceleration values
%constant Variable list
massOfTractor = 8000 ;%kg
massOfSemiUnload = 7000 ; %kg
massOfSemiLoaded = 33000; %kg
gravity = 10; %m/s^2
DistanceCGtoFrontAxle = 1.2 ; %m
DistanceCGtoRearAxle = 2.4 ; %m
DistanceCGTractortoCoupling = 1.6; %m
DistanceCGSemitoCoupling = 4.8 ; %m
DistanceFrontToRearAxle = 1.4 ; %m
DistanceCGTrailertoCentralAxle = 2.7;
CGHeightTractor = 0.9; %m
CouplingHeight = 1.2; %m
CGHeightSemiUnloaded = 0.8; %m
CGHeightSemiloaded = 1.8 ; %m


k = linspace(0, -0.6, 100); % 100 points from 0 to 6

%Notes
%rewrite formula's for unloaded - replace small changes in the current
%formula
% For solo we need to find the formula again and boom done


%Solo truck calculations



F_zc_solo = 0*k;
F_z2_solo = (DistanceCGtoFrontAxle+k.*CGHeightTractor)/(DistanceCGtoFrontAxle+DistanceCGtoRearAxle)*massOfTractor*gravity;
F_z1_solo = (DistanceCGtoRearAxle-k.*CGHeightTractor)/(DistanceCGtoFrontAxle+DistanceCGtoRearAxle)*massOfTractor*gravity;


F_x1_solo = F_z1_solo.*k;
F_x2_solo = F_z2_solo.*k;
F_xc_solo = F_zc_solo.*k;


%solo plots F_z
figure;
plot(k, F_zc_solo, 'LineWidth', 2);
hold on; % keep the first plot
plot(k, F_z2_solo, 'LineWidth', 2);
plot(k, F_z1_solo, 'LineWidth', 2);
hold off;
xlabel('k');
ylabel('Force');
title('Comparison of F\_zc and F\_z2 vs k SOLO TRACTOR');
legend('F\_zc','F\_z2','F\_z1');
grid on;

%solo plots F_x
figure;
hold on; % keep the first plot
plot(k, F_x2_solo , 'LineWidth', 2);
plot(k, F_x1_solo, 'LineWidth', 2);
plot(k, F_xc_solo, 'LineWidth', 2);
hold off;
xlabel('k');
ylabel('Force');
title('Comparison of F\_x2 and F\_x1 vs k SOLO TRACTOR');
legend('F\_x2','F\_x1','F\_xc');
grid on;





%Unloaded calculations
F_z1_unloaded = ...
    (DistanceCGtoRearAxle - k .* CGHeightTractor) ./ (DistanceCGtoFrontAxle + DistanceCGtoRearAxle) .* massOfTractor .* gravity ...
  + ((DistanceCGTrailertoCentralAxle - k .* CGHeightSemiUnloaded) .* (DistanceCGtoRearAxle - k .* CouplingHeight - DistanceCGTractortoCoupling)) ...
    ./ ((DistanceCGSemitoCoupling + DistanceCGTrailertoCentralAxle - k .* CouplingHeight) .* (DistanceCGtoFrontAxle + DistanceCGtoRearAxle)) ...
    .* massOfSemiUnload .* gravity;


% Total F_z2
F_z2_unloaded = ...
    (DistanceCGtoFrontAxle + k .* CGHeightTractor) ./ (DistanceCGtoFrontAxle + DistanceCGtoRearAxle) .* massOfTractor .* gravity ...
  + ((DistanceCGTrailertoCentralAxle - k .* CGHeightSemiUnloaded) .* (DistanceCGtoFrontAxle + k .* CouplingHeight + DistanceCGTractortoCoupling)) ...
    ./ ((DistanceCGSemitoCoupling + DistanceCGTrailertoCentralAxle - k .* CouplingHeight) .* (DistanceCGtoFrontAxle + DistanceCGtoRearAxle)) ...
    .* massOfSemiUnload .* gravity;


F_zc_unloaded = ...
    (DistanceCGTrailertoCentralAxle - k .* CGHeightSemiUnloaded) ...
    ./ (DistanceCGSemitoCoupling + DistanceCGTrailertoCentralAxle - k .* CouplingHeight) ...
    .* massOfSemiUnload .* gravity;




F_x2_unloaded = F_z2_unloaded.*k;
F_x1_unloaded = F_z1_unloaded.*k;
F_xc_unloaded = k.*(massOfTractor*gravity+F_zc_unloaded)- massOfTractor*k*gravity;


%unloaded plots F_z
figure;
plot(k, F_zc_unloaded, 'LineWidth', 2);
hold on; % keep the first plot
plot(k, F_z2_unloaded, 'LineWidth', 2);
plot(k, F_z1_unloaded, 'LineWidth', 2);
hold off;
xlabel('k');
ylabel('Force');
title('Comparison of F\_zc and F\_z2 vs k UNLOADED');
legend('F\_zc','F\_z2','F\_z1');
grid on;

%unlaoded plots F_x
figure;
hold on; % keep the first plot
plot(k, F_x2_unloaded , 'LineWidth', 2);
plot(k, F_x1_unloaded, 'LineWidth', 2);
plot(k, F_xc_unloaded, 'LineWidth', 2);
hold off;
xlabel('k');
ylabel('Force');
title('Comparison of F\_x2 and F\_x1 vs k UNLOADED');
legend('F\_x2','F\_x1','F\_xc');
grid on;

% Loaded calculations
F_z1_loaded = ...
    (DistanceCGtoRearAxle - k .* CGHeightTractor) ./ (DistanceCGtoFrontAxle + DistanceCGtoRearAxle) .* massOfTractor .* gravity ...
  + ((DistanceCGTrailertoCentralAxle - k .* CGHeightSemiloaded) .* (DistanceCGtoRearAxle - k .* CouplingHeight - DistanceCGTractortoCoupling)) ...
    ./ ((DistanceCGSemitoCoupling + DistanceCGTrailertoCentralAxle - k .* CouplingHeight) .* (DistanceCGtoFrontAxle + DistanceCGtoRearAxle)) ...
    .* massOfSemiLoaded .* gravity;


% Total F_z2
F_z2_loaded = ...
    (DistanceCGtoFrontAxle + k .* CGHeightTractor) ./ (DistanceCGtoFrontAxle + DistanceCGtoRearAxle) .* massOfTractor .* gravity ...
  + ((DistanceCGTrailertoCentralAxle - k .* CGHeightSemiloaded) .* (DistanceCGtoFrontAxle + k .* CouplingHeight + DistanceCGTractortoCoupling)) ...
    ./ ((DistanceCGSemitoCoupling + DistanceCGTrailertoCentralAxle - k .* CouplingHeight) .* (DistanceCGtoFrontAxle + DistanceCGtoRearAxle)) ...
    .* massOfSemiLoaded .* gravity;


F_zc_loaded = ...
    (DistanceCGTrailertoCentralAxle - k .* CGHeightSemiloaded) ...
    ./ (DistanceCGSemitoCoupling + DistanceCGTrailertoCentralAxle - k .* CouplingHeight) ...
    .* massOfSemiLoaded .* gravity;


F_x2_loaded = F_z2_loaded .* k;
F_x1_loaded = F_z1_loaded .* k;
F_xc_loaded = k .* (massOfTractor * gravity + F_zc_loaded) - massOfTractor * k * gravity;

%unloaded plots F_z
figure;
plot(k, F_zc_loaded, 'LineWidth', 2);
hold on; % keep the first plot
plot(k, F_z2_loaded, 'LineWidth', 2);
plot(k, F_z1_loaded, 'LineWidth', 2);
hold off;
xlabel('k');
ylabel('Force');
title('Comparison of F\_zc and F\_z2 vs k LOADED');
legend('F\_zc','F\_z2','F\_z1');
grid on;

%unlaoded plots F_x
figure;
hold on; % keep the first plot
plot(k, F_x2_loaded , 'LineWidth', 2);
plot(k, F_x1_loaded, 'LineWidth', 2);
plot(k, F_xc_loaded, 'LineWidth', 2);
hold off;
xlabel('k');
ylabel('Force');
title('Comparison of F\_x2 and F\_x1 vs k LOADED');
legend('F\_x2','F\_x1','F\_xc');
grid on;