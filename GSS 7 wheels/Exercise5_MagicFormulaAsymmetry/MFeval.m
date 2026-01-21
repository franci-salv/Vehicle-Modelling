function [Fx,Fy,Mz]=MFeval(Fz,kappa,alpha,gamma,MF)
% simplified call to Magic Formula tyre model (not using full functionality)

alpha_F      =     alpha;   % no distinction between alpha for Fy and Mz
alpha_M      =     alpha;
Vx           =        10;   % forward velocity
inflp        = MF.inflp0;   % use nominal inflation pressure

[Fx,Fy,Mx,My,Mz]=MF6eval(Fz,kappa,alpha_F,alpha_M,gamma,Vx,inflp,MF);
end