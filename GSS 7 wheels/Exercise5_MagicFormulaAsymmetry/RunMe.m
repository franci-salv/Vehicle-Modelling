% load MF structure with Magic Formula parameters
load TNO_car205_60R15_revISO

% plot Magic Formula for Fz=4000 N
Plot_MagicFormula(MF,4000)

Fz    = 3000;
kappa =    0;
alpha =    0;
gamma =    0;

% Magic Formula evaluation (note that the forces and moments are non-zero...)
[Fx,Fy,Mz]=MFeval(Fz, kappa, alpha, gamma, MF)