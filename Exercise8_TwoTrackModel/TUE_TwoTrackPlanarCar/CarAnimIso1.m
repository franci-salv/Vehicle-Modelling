function [sys,x0,str,ts,simStateCompliance] = CarAnimIso1(t,x,u,flag,d)
% S-function to execute an animation in Simulink

% derived from MATLAB/Simulink demo model: penddemo.m
% (c) 2020 Igo Besselink - TU Eindhoven Dynamics & Control

switch flag,
    case 0,
        [sys,x0,str,ts,simStateCompliance]=mdlInitializeSizes(d);
        if d.sim.car_anim_on==1
          LocalAnimInit(d);                   % create (or update already existing) Animation Figure
        end
    case 2,
        if d.sim.car_anim_on==1
            fig = get_param(gcbh,'UserData');
            if ishghandle(fig, 'figure'),
                if strcmp(get(fig,'Visible'),'on'),
                    ud = get(fig,'UserData');
                    LocalAnimUpdate(t,ud,u,d);  % update Animation Figure
                end
            end;
        end;
        sys = [];
    case { 1, 3, 4, 9 },
        sys = [];
    case 'DeleteBlock',
        fig = get_param(gcbh,'UserData');
        if ishghandle(fig, 'figure'),
            delete(fig);
            set_param(gcbh,'UserData',-1)
        end
    case 'DeleteFigure',
        ud = get(gcbf,'UserData');
        set_param(ud.Block,'UserData',-1);
    otherwise
        error(message('simdemos:general:UnhandledFlag', num2str( flag )));
end


function [sys,x0,str,ts,simStateCompliance]=mdlInitializeSizes(d)
% initialisation
sizes = simsizes;
sizes.NumContStates  = 0;
sizes.NumDiscStates  = 0;
sizes.NumOutputs     = 0;
sizes.NumInputs      = 22;   % 22 inputs from Simulink model
sizes.DirFeedthrough = 0;
sizes.NumSampleTimes = 1;
sys = simsizes(sizes);
x0  = [];
str = [];
ts  = [1/d.sim.fs 0];        % use same sample time as to Workspace blocks in Simulink model 
simStateCompliance = 'DefaultSimState';


function LocalAnimUpdate(time,ud,u,d)
% calculate the lines used for the vehicle representation
[LineData]=CarCoordinates(u,d); 

% update the coordinates and time field
set(ud.Body,'XData',LineData.xbt,'YData',LineData.ybt);
set(ud.Tyres,'XData',LineData.xtt,'YData',LineData.ytt);
set(ud.ForcesFx,'XData',LineData.xfxt,'YData',LineData.yfxt);
set(ud.ForcesFy,'XData',LineData.xfyt,'YData',LineData.yfyt);
set(ud.FricCircle,'XData',LineData.xet,'YData',LineData.yet);
set(ud.VelocityU,'XData',LineData.xut,'YData',LineData.yut);
set(ud.VelocityV,'XData',LineData.xvt,'YData',LineData.yvt);
set(ud.TimeField,'String',sprintf('%6.3f',time));
pause(0)
drawnow


function LocalAnimInit(d)
sys = get_param(gcs,'Parent');

% initial conditions (note: u is undefined at this time)
TimeClock = 0;                  % assume the time to be zero
u=zeros(22,1);                  % assume all 22 inputs to be zero
[LineData]=CarCoordinates(u,d); % calculate the lines used for the vehicle representation

Fig = get_param(gcbh,'UserData');
if ishghandle(Fig ,'figure'),
    % Animation Figure already exists...
    FigUD = get(Fig,'UserData');
    set(FigUD.TimeField,'String',sprintf('%6.3f',TimeClock));
    set(FigUD.Body,'XData',LineData.xbt,'YData',LineData.ybt);
    set(FigUD.Tyres,'XData',LineData.xtt,'YData',LineData.ytt);
    set(FigUD.ForcesFx,'XData',LineData.xfxt,'YData',LineData.yfxt);
    set(FigUD.ForcesFy,'XData',LineData.xfyt,'YData',LineData.yfyt);
    set(FigUD.FricCircle,'XData',LineData.xet,'YData',LineData.yet);
    set(FigUD.VelocityU,'XData',LineData.xut,'YData',LineData.yut);
    set(FigUD.VelocityV,'XData',LineData.xvt,'YData',LineData.yvt);
    figure(Fig);
    return
end

% create new Animation Figure 
FigureName = 'Car Visualization (CarAnimIso1)';
Fig = figure(...
    'Units',           'pixel',...
    'Position',        [100 100 700 700],...
    'Name',            FigureName,...
    'NumberTitle',     'off',...
    'IntegerHandle',   'off',...
    'HandleVisibility','callback',...
    'Resize',          'off',...
    'DeleteFcn',       'CarAnimIso1([],[],[],''DeleteFigure'')');
AxesH = axes(...
    'Parent',  Fig,...
    'Units',   'pixel',...
    'Position',[50 50 650 650],...
    'CLim',    [1 64], ...
    'Xlim',    [-3 3],...
    'Ylim',    [-3 3],...
    'Visible', 'off');

Body = line(...
    'Parent',   AxesH,...
    'XData',    LineData.xbt,...
    'YData',    LineData.ybt,...
    'LineWidth',3, ...
    'Color','k',...
    'Marker','.', ...
    'MarkerSize',1);

Tyres = line(...
    'Parent',   AxesH,...
    'XData',    LineData.xtt,...
    'YData',    LineData.ytt,...
    'LineWidth',15, ...
    'Marker','.', ...
    'Color','k',...
    'MarkerSize',45);

ForcesFx = line(...
    'Parent',   AxesH,...
    'XData',    LineData.xfxt,...
    'YData',    LineData.yfxt,...
    'LineWidth',4, ...
    'Marker','.', ...
    'Color','r',...
    'MarkerSize',1);

ForcesFy = line(...
    'Parent',   AxesH,...
    'XData',    LineData.xfyt,...
    'YData',    LineData.yfyt,...
    'LineWidth',4, ...
    'Marker','.', ...
    'Color','r',...
    'MarkerSize',1);

FricCircle = line(...
    'Parent',   AxesH,...
    'XData',    LineData.xet,...
    'YData',    LineData.yet,...
    'LineWidth',2, ...
    'Marker','.', ...
    'Color','r',...
    'MarkerSize',1);

VelocityU = line(...
    'Parent',   AxesH,...
    'XData',    LineData.xut,...
    'YData',    LineData.yut,...
    'LineWidth',2, ...
    'Marker','.', ...
    'Color','g',...
    'MarkerSize',1);

VelocityV = line(...
    'Parent',   AxesH,...
    'XData',    LineData.xvt,...
    'YData',    LineData.yvt,...
    'LineWidth',2, ...
    'Marker','.', ...
    'Color','g',...
    'MarkerSize',1);

uicontrol(...
    'Parent',             Fig,...
    'Style',              'text',...
    'Units',              'pixel',...
    'Position',           [0 0 50 18], ...
    'HorizontalAlignment','right',...
    'String',             'time: ');

TimeField = uicontrol(...
    'Parent',             Fig,...
    'Style',              'text',...
    'Units',              'pixel', ...
    'Position',           [50 0 50 18],...
    'HorizontalAlignment','left',...
    'String',             sprintf('%6.3f',TimeClock));

FigUD.Body         = Body;
FigUD.Tyres        = Tyres;
FigUD.ForcesFx     = ForcesFx;
FigUD.ForcesFy     = ForcesFy;
FigUD.FricCircle   = FricCircle;
FigUD.VelocityU    = VelocityU;
FigUD.VelocityV    = VelocityV;
FigUD.TimeField    = TimeField;
FigUD.Block        = get_param(gcbh,'Handle');
set(Fig,'UserData',FigUD);

drawnow
set_param(gcbh,'UserData',Fig);
return


function [LineData]=CarCoordinates(u,d)
% calculate the coordinates to draw car body, tyres, forces, friction ellipse, etc.

l    = d.chassis.wheelbase;
pw   = d.chassis.massdistr;
a1   = l*(1-pw);
a2   = l*pw;
s1   = d.chassis.front.trackwidth/2;
s2   = d.chassis.rear.trackwidth/2;

% body
xb=[a1+0.5  a1+0.5 -a2-1   -a2-1   a1+0.5];
yb=[s1+0.1 -s1-0.1 -s2-0.1  s2+0.1 s1+0.1];

% tyre
sc=1;
xt=[ a1-0.3*cos(sc*u(1))  a1+0.3*cos(sc*u(1)) NaN  a1-0.3*cos(sc*u(2))  a1+0.3*cos(sc*u(2)) NaN ...
    -a2-0.3*cos(sc*u(3)) -a2+0.3*cos(sc*u(3)) NaN -a2-0.3*cos(sc*u(4)) -a2+0.3*cos(sc*u(4)) ];
yt=[ s1-0.3*sin(sc*u(1))  s1+0.3*sin(sc*u(1)) NaN -s1-0.3*sin(sc*u(2)) -s1+0.3*sin(sc*u(2)) NaN...
     s2-0.3*sin(sc*u(3))  s2+0.3*sin(sc*u(3)) NaN -s2-0.3*sin(sc*u(4)) -s2+0.3*sin(sc*u(4)) ];

% forces
scale=1e-4;
% xf=[ a1  a1+scale*u(5)  NaN  a1  a1+scale*u(6)  NaN -a2 -a2+scale*u(7)   NaN  -a2 -a2+scale*u(8) ];
% yf=[ s1  s1+scale*u(9)  NaN -s1 -s1+scale*u(10) NaN  s1  s1+scale*u(11)  NaN  -s1 -s1+scale*u(12)];

%Fx
xfx=[ a1  a1+scale*u(5)*cos(sc*u(1))  NaN  a1  a1+scale*u(6)*cos(sc*u(2)) NaN -a2 -a2+scale*u(7)*cos(sc*u(3)) NaN  -a2 -a2+scale*u(8)*cos(sc*u(4)) ];
yfx=[ s1  s1+scale*u(5)*sin(sc*u(1))  NaN -s1 -s1+scale*u(6)*sin(sc*u(2)) NaN  s2  s2+scale*u(7)*sin(sc*u(3)) NaN  -s2 -s2+scale*u(8)*sin(sc*u(4)) ];

%Fy
xfy=[ a1  a1-scale*u(9)*sin(sc*u(1))  NaN  a1  a1-scale*u(10)*sin(sc*u(2)) NaN -a2 -a2-scale*u(11)*sin(sc*u(3)) NaN  -a2 -a2-scale*u(12)*sin(sc*u(4)) ];
yfy=[ s1  s1+scale*u(9)*cos(sc*u(1))  NaN -s1 -s1+scale*u(10)*cos(sc*u(2)) NaN  s2  s2+scale*u(11)*cos(sc*u(3)) NaN  -s2 -s2+scale*u(12)*cos(sc*u(4)) ];

% friction-circle
angle=[0:10:360]*pi/180;
cx=sin(angle);
cy=cos(angle);
xe=[ a1+scale*cx*u(13) NaN  a1+scale*cx*u(14) NaN -a2+scale*cx*u(15) NaN -a2+scale*cx*u(16)];
ye=[ s1+scale*cy*u(13) NaN -s1+scale*cy*u(14) NaN  s2+scale*cy*u(15) NaN -s2+scale*cy*u(16)];

% velocity
vscale=0.1;
xu=[0 vscale*u(17) vscale*u(17)*0.9  vscale*u(17)*0.9  vscale*u(17)];
yu=[0 0            vscale*u(17)*0.1 -vscale*u(17)*0.1  0];

xv=[0 0            vscale*u(18)*0.1 -vscale*u(18)*0.1  0];
yv=[0 vscale*u(18) vscale*u(18)*0.9  vscale*u(18)*0.9  vscale*u(18)];

% transformation
LineData.xbt= xb*cos(u(22)) -yb*sin(u(22));
LineData.ybt= xb*sin(u(22)) +yb*cos(u(22));

LineData.xtt= xt*cos(u(22)) -yt*sin(u(22));
LineData.ytt= xt*sin(u(22)) +yt*cos(u(22));

LineData.xfxt= xfx*cos(u(22)) -yfx*sin(u(22));
LineData.yfxt= xfx*sin(u(22)) +yfx*cos(u(22));

LineData.xfyt= xfy*cos(u(22)) -yfy*sin(u(22));
LineData.yfyt= xfy*sin(u(22)) +yfy*cos(u(22));

LineData.xet= xe*cos(u(22)) -ye*sin(u(22));
LineData.yet= xe*sin(u(22)) +ye*cos(u(22));

LineData.xut= xu*cos(u(22)) -yu*sin(u(22));
LineData.yut= xu*sin(u(22)) +yu*cos(u(22));

LineData.xvt= xv*cos(u(22)) -yv*sin(u(22));
LineData.yvt= xv*sin(u(22)) +yv*cos(u(22));
