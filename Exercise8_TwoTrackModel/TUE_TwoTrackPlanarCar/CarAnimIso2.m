function [sys,x0,str,ts,simStateCompliance] = CarAnimIso2(t,x,u,flag,d)
% S-function to execute an animation in Simulink

% derived from MATLAB/Simulink demo model: penddemo.m
% (c) 2020 Igo Besselink - TU Eindhoven Dynamics & Control

switch flag,
    case 0,
        [sys,x0,str,ts,simStateCompliance]=mdlInitializeSizes(d);
        if d.sim.path_anim_on==1
          LocalAnimInit(d);                   % create (or update already existing) Animation Figure
        end
    case 2,
        if d.sim.path_anim_on==1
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
sizes.NumInputs      = 3;   % 3 inputs from Simulink model
sizes.DirFeedthrough = 0;
sizes.NumSampleTimes = 1;
sys = simsizes(sizes);
x0  = [];
str = [];
ts  = [10/d.sim.fs 0];        % use same sample time as to Workspace blocks in Simulink model 
simStateCompliance = 'DefaultSimState';


function LocalAnimUpdate(time,ud,u,d)
% calculate the lines used for the vehicle representation
[LineData]=CarCoordinates(u,d); 

% trace of vehicle
line(...
    'Parent',   ud.AxesH,...
    'XData',    u(1),...
    'YData',    u(2),...
    'LineWidth',5, ...
    'Color','b',...
    'Marker','.', ...
    'MarkerSize',5);

%update the coordinates and time field
set(ud.Body,'XData',LineData.xbt,'YData',LineData.ybt);
set(ud.TimeField,'String',sprintf('%6.3f',time));

pause(0)
drawnow


function LocalAnimInit(d)
sys = get_param(gcs,'Parent');

% initial conditions (note: u is undefined at this time)
TimeClock = 0;                  % assume the time to be zero
u=zeros(3,1);                   % assume all 3 inputs to be zero
[LineData]=CarCoordinates(u,d); % calculate the lines used for the vehicle representation

Fig = get_param(gcbh,'UserData');
if ishghandle(Fig ,'figure'),
    % Animation Figure already exists...
    FigUD = get(Fig,'UserData');
    set(FigUD.Body,'XData',LineData.xbt,'YData',LineData.ybt);
    set(FigUD.TimeField,'String',sprintf('%6.3f',TimeClock));
    figure(Fig);
    return
end

% create new Animation Figure 
FigureName = 'Trajectory Visualization (CarAnimIso2)';
Fig = figure(...
    'Units',           'pixel',...
    'Position',        [820 100 700 700],...
    'Name',            FigureName,...
    'NumberTitle',     'off',...
    'IntegerHandle',   'off',...
    'HandleVisibility','callback',...
    'Resize',          'off',...
    'DeleteFcn',       'CarAnimIso2([],[],[],''DeleteFigure'')');

AxesH = axes(...
    'Parent',  Fig,...
    'Units',   'pixel',...
    'Position',[50 50 650 650],...
    'CLim',    [1 64], ...
    'Xlim',    [-10   190],...
    'Ylim',    [-100   100],...
    'NextPlot', 'add',...
    'Visible', 'off');

Body = line(...
    'Parent',   AxesH,...
    'XData',    LineData.xbt,...
    'YData',    LineData.ybt,...
    'LineWidth',1, ...
    'Color','k',...
    'Marker','.', ...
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

FigUD.AxesH        = AxesH;
FigUD.Body         = Body;
FigUD.TimeField    = TimeField;
FigUD.Block        = get_param(gcbh,'Handle');
set(Fig,'UserData',FigUD);

drawnow
set_param(gcbh,'UserData',Fig);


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

xg=u(1);
yg=u(2);

% transformation
LineData.xbt= xg +xb*cos(u(3)) -yb*sin(u(3));
LineData.ybt= yg +xb*sin(u(3)) +yb*cos(u(3));
