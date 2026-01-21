function [Fx,Fy,Mx,My,Mz]=MF6eval(Fz,kappa,alpha_F,alpha_M,gamma,Vx,inflp,MF)
% TU/e implementation of Magic Formula versions 6.0/6.1/6.2

if ~(MF.fittyp == 6 | MF.fittyp == 61 | MF.fittyp == 62)
    error('incorrect Magic Formula Data: MF6eval only works with FITTYP = 6/61/62')
end

Fz_scaling = min(max(Fz./MF.limits.Fz(1),0),1);
Fz         = min(max(Fz,MF.limits.Fz(1)),MF.limits.Fz(2));
kappa      = min(max(kappa,MF.limits.kappa(1)),MF.limits.kappa(2));
alpha_F    = min(max(alpha_F,MF.limits.alpha(1)),MF.limits.alpha(2));
alpha_M    = min(max(alpha_M,MF.limits.alpha(1)),MF.limits.alpha(2));
gamma      = min(max(gamma,MF.limits.gamma(1)),MF.limits.gamma(2));
inflp      = min(max(inflp,MF.limits.inflp(1)),MF.limits.inflp(2));

dfz=(Fz-MF.Fz0)/MF.Fz0; 
dpi=(inflp-MF.inflp0)/MF.inflp0; 

%****LONGITUDINAL FORCE (Fx)***********
Cx=MF.long.pCx1*MF.scaling.lCx;
mu_x=(MF.long.pDx1+MF.long.pDx2.*dfz).*(1-MF.long.pDx3*gamma.^2).*(1+MF.long.ppx3*dpi+MF.long.ppx4*dpi.^2)*MF.scaling.lmux;
Dx=mu_x.*Fz;
Kx=(MF.long.pKx1+MF.long.pKx2*dfz).*exp(MF.long.pKx3*dfz).*(1+MF.long.ppx1*dpi+MF.long.ppx2*dpi.^2).*Fz*MF.scaling.lKx;
Bx=Kx./(Cx*Dx);
SHx=(MF.long.pHx1+MF.long.pHx2*dfz)*MF.scaling.lHx;        
kappa_x=kappa+SHx;
Ex=(MF.long.pEx1+MF.long.pEx2*dfz+MF.long.pEx3*dfz.^2).*(1-MF.long.pEx4*sign(kappa_x))*MF.scaling.lEx;
Ex=min(Ex,1);
SVx=(MF.long.pVx1+MF.long.pVx2*dfz).*Fz*MF.scaling.lVx*MF.scaling.lmux;

Bxalpha=(MF.long.rBx1+MF.long.rBx3*gamma.^2).*cos(atan(MF.long.rBx2*kappa))*MF.scaling.lxal;
Cxalpha=MF.long.rCx1;
Exalpha=MF.long.rEx1+MF.long.rEx2*dfz;
Exalpha=min(Exalpha,1);
SHxalpha=MF.long.rHx1;
alpha_s=alpha_F+SHxalpha;
Gxalpha=(cos(Cxalpha.*atan(Bxalpha.*alpha_s-Exalpha.*(Bxalpha.*alpha_s-atan(Bxalpha.*alpha_s)))))./(cos(Cxalpha.*atan(Bxalpha.*SHxalpha-Exalpha.*(Bxalpha.*SHxalpha-atan(Bxalpha.*SHxalpha)))));

Fx=(Dx.*sin(Cx*atan(Bx.*kappa_x-Ex.*(Bx.*kappa_x-atan(Bx.*kappa_x))))+SVx).*Gxalpha;

%****LATERAL FORCE (Fy)****************
Cy=MF.lat.pCy1*MF.scaling.lCy;
mu_y=(MF.lat.pDy1+MF.lat.pDy2*dfz).*(1-MF.lat.pDy3*gamma.^2).*(1+MF.lat.ppy3*dpi+MF.lat.ppy4*dpi.^2).*MF.scaling.lmuy;
Dy=mu_y.*Fz;
Kyalpha=MF.lat.pKy1*MF.Fz0.*(1+MF.lat.ppy1*dpi).*sin(MF.lat.pKy4*atan((Fz./((MF.lat.pKy2+MF.lat.pKy5*gamma.^2).*(1+MF.lat.ppy2*dpi).*MF.Fz0)))).*(1-MF.lat.pKy3*(abs(gamma)))*MF.scaling.lKy;
By=Kyalpha./(Cy.*Dy);
Kygamma=(MF.lat.pKy6+MF.lat.pKy7*dfz).*(1+MF.lat.ppy5*dpi).*Fz*MF.scaling.lKyc;
SVygamma=Fz.*(MF.lat.pVy3+MF.lat.pVy4*dfz).*gamma*MF.scaling.lKyc*MF.scaling.lmuy;
SHygamma=(Kygamma.*gamma-SVygamma)./Kyalpha;
SHy0=(MF.lat.pHy1+MF.lat.pHy2*dfz)*MF.scaling.lHy; 
SHy=SHy0+SHygamma;
alpha_y=alpha_F+SHy;
Ey=(MF.lat.pEy1+MF.lat.pEy2*dfz).*(1+MF.lat.pEy5*gamma.^2-(MF.lat.pEy3+MF.lat.pEy4*gamma).*sign(alpha_y))*MF.scaling.lEy;
Ey=min(Ey,1);
SVy0=Fz.*(MF.lat.pVy1+MF.lat.pVy2*dfz)*MF.scaling.lVy*MF.scaling.lmuy;
SVy=SVy0+SVygamma;
Fyp=Dy.*sin(Cy.*atan(By.*alpha_y-Ey.*(By.*alpha_y-atan(By.*alpha_y)))) + SVy;

Bykappa=(MF.lat.rBy1+MF.lat.rBy4*gamma.^2).*cos(atan(MF.lat.rBy2*(alpha_F-MF.lat.rBy3)))*MF.scaling.lyka;
Cykappa=MF.lat.rCy1;
Eykappa=MF.lat.rEy1+MF.lat.rEy2*dfz;
Eykappa=min(Eykappa,1);
SHykappa=MF.lat.rHy1+MF.lat.rHy2*dfz;
kappa_s=kappa+SHykappa;
Gykappa=(cos(Cykappa.*atan(Bykappa.*kappa_s-Eykappa.*(Bykappa.*kappa_s-atan(Bykappa.*kappa_s)))))./(cos(Cykappa.*atan(Bykappa.*SHykappa-Eykappa.*(Bykappa.*SHykappa-atan(Bykappa.*SHykappa)))));

DVykappa=mu_y.*Fz.*(MF.lat.rVy1+MF.lat.rVy2*dfz+MF.lat.rVy3*gamma).*cos(atan(MF.lat.rVy4*alpha_F));
SVykappa=DVykappa.*sin(MF.lat.rVy5*atan(MF.lat.rVy6*kappa))*MF.scaling.lVyka;

Fy = Gykappa.*Fyp + SVykappa;

%****OVERTURNING MOMENT (Mx)************
Amx=MF.overturn.qsx1*MF.scaling.lVMx;
Bmx=MF.overturn.qsx2*gamma.*(1+MF.overturn.ppmx1*dpi);
Cmx=MF.overturn.qsx3*(Fy./MF.Fz0);
Dmx=MF.overturn.qsx4.*cos(MF.overturn.qsx5.*atan((MF.overturn.qsx6.*Fz./MF.Fz0).^2)).*sin(MF.overturn.qsx7.*gamma+MF.overturn.qsx8.*atan(MF.overturn.qsx9.*Fy./MF.Fz0));
Emx=MF.overturn.qsx10.*atan(MF.overturn.qsx11*Fz./MF.Fz0).*gamma;

Mx=MF.R0.*Fz.*MF.scaling.lMx.*(Amx-Bmx+Cmx+Dmx+Emx);

%****ROLLING RESISTANCE MOMENT (My)****
Amy=MF.rollres.qsy1;
Bmy=MF.rollres.qsy2*Fx/MF.Fz0;
Cmy=MF.rollres.qsy3*abs(Vx/MF.V0);
Dmy=MF.rollres.qsy4*((Vx/MF.V0).^4);
Emy=MF.rollres.qsy5*gamma.^2;
Fmy=MF.rollres.qsy6*Fz/MF.Fz0.*gamma.^2;

My=-MF.R0*MF.Fz0*MF.scaling.lMy.*(Amy+Bmy+Cmy+Dmy+Emy+Fmy).*((Fz/MF.Fz0).^MF.rollres.qsy7).*((inflp/MF.inflp0).^MF.rollres.qsy8);

%****SELF ALIGNING MOMENT (Mz)*********
Bt=(MF.align.qBz1+MF.align.qBz2*dfz+MF.align.qBz3*dfz.^2).*(1+MF.align.qBz4*gamma+MF.align.qBz5*abs(gamma))*MF.scaling.lKy/MF.scaling.lmuy;
Ct=MF.align.qCz1;
Dt=(MF.align.qDz1+MF.align.qDz2*dfz).*(1-MF.align.ppz1*dpi).*(1+MF.align.qDz3*gamma+MF.align.qDz4*gamma.^2).*Fz*MF.R0*MF.scaling.ltr/MF.Fz0;
SHt=MF.align.qHz1+MF.align.qHz2*dfz+(MF.align.qHz3+MF.align.qHz4*dfz).*gamma;
alpha_t=alpha_M+SHt;
alpha_teq=atan(((tan(alpha_t)).^2+((Kx./Kyalpha).^2).*kappa.^2).^0.5).*sign(alpha_t);
Et=(MF.align.qEz1+MF.align.qEz2*dfz+MF.align.qEz3*dfz.^2).*(1+(MF.align.qEz4+MF.align.qEz5*gamma)*(2/pi).*atan(Bt.*Ct.*alpha_t));
Et=min(Et,1);
t=Dt.*cos(Ct.*atan(Bt.*alpha_teq-Et.*(Bt.*alpha_teq-atan(Bt.*alpha_teq)))).*cos(alpha_M).*sign(Vx);

Br=MF.align.qBz9*MF.scaling.lKy/MF.scaling.lmuy+MF.align.qBz10*By.*Cy;
Dr=((MF.align.qDz6+MF.align.qDz7*dfz).*MF.scaling.lres+(MF.align.qDz8+MF.align.qDz9*dfz).*(1+MF.align.ppz2*dpi).*gamma*MF.scaling.lKzc+(MF.align.qDz10+MF.align.qDz11*dfz).*gamma.*abs(gamma)*MF.scaling.lKzc).*Fz*MF.R0*MF.scaling.lmuy;
alpha_r=alpha_M+SHy+SVy./Kyalpha;
alpha_req=atan(((tan(alpha_r)).^2+((Kx./Kyalpha).^2).*kappa.^2).^0.5).*sign(alpha_r);
Mzr=Dr.*cos(atan(Br.*alpha_req)).*cos(alpha_M).*sign(Vx);

mu_y0=(MF.lat.pDy1+MF.lat.pDy2*dfz).*(1+MF.lat.ppy3*dpi+MF.lat.ppy4*dpi.^2).*MF.scaling.lmuy;
Dy0=mu_y0.*Fz;
Kyalpha0=MF.lat.pKy1*MF.Fz0.*(1+MF.lat.ppy1*dpi).*sin(MF.lat.pKy4*atan((Fz./(MF.lat.pKy2*(1+MF.lat.ppy2*dpi).*MF.Fz0)))).*MF.scaling.lKy;
By0=Kyalpha0./(Cy.*Dy0);
alpha_y0=alpha_F+SHy0;
Ey0=(MF.lat.pEy1+MF.lat.pEy2*dfz).*(1-MF.lat.pEy3*sign(alpha_y))*MF.scaling.lEy;
Ey0=min(Ey0,1);
Fyp0=Dy0.*sin(Cy.*atan(By0.*alpha_y0-Ey0.*(By0.*alpha_y0-atan(By0.*alpha_y0))))+SVy0;
Bykappa0=MF.lat.rBy1*cos(atan(MF.lat.rBy2*(alpha_F-MF.lat.rBy3)))*MF.scaling.lyka;
Gykappa0=(cos(Cykappa.*atan(Bykappa0.*kappa_s-Eykappa.*(Bykappa0.*kappa_s-atan(Bykappa0.*kappa_s)))))./(cos(Cykappa.*atan(Bykappa0.*SHykappa-Eykappa.*(Bykappa0.*SHykappa-atan(Bykappa0.*SHykappa)))));

s=(MF.align.ssz1+MF.align.ssz2*(Fy/MF.Fz0)+(MF.align.ssz3+MF.align.ssz4*dfz).*gamma)*MF.R0*MF.scaling.ls;

Mz = -t.*Fyp0.*Gykappa0 + Mzr + s.*Fx;

Fx=Fx.*Fz_scaling;
Fy=Fy.*Fz_scaling;
Mx=Mx.*Fz_scaling;
My=My.*Fz_scaling;
Mz=Mz.*Fz_scaling;
end