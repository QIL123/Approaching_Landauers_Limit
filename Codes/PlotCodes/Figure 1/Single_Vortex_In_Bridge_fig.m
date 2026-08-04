
clear
close all


% set figure
len=2.8; %cm
width=2.1; %cm

newfig=figure('NumberTitle', 'off', 'Name', 'Fit');
Position=[0.52 1.04 width len];
clf
set(newfig,'Units','in')
set(newfig,'Position',Position,'Color',[1 1 1],'papersize',[width len]/2.54)
fontcolor=[1 1 1]*0;
linewidth=1;
linewidth_curve=1;
fontsize=12;
FontName='Arial';
Multiplyer3Layer=6;

%Multiplyer6Layer=2;


% plot a
Xnum=1; %axis in X
Ynum=1; %axis in Y
% spaceX=(width-Xnum*X_size)/(Xnum+1);
% spaceY=(len-Ynum*Y_size)/(Ynum+1);
spaceX=0.05;
spaceY=0.05;
X_size=2;
factor=1;
Y_size=X_size*factor;
X0=0; %general offset
Y0=0.3;%general offset

[r,g,b]=Analyze_Support.Get_Gold();

% posfig=[spaceX spaceY X_size  Y_size];
for i=1:Ynum
    for j=1:Xnum
        x0=X0+spaceX*j+X_size*(j-1);
        y0=Y0+spaceY*i+Y_size*(i-1);
        posfig(i,j)={[x0 y0 X_size Y_size]};
        figs(i,j)=axes('Parent',newfig,...
            'ZColor',fontcolor,'YColor','none','XColor','none',...
            'LineWidth',linewidth,...
            'FontSize',fontsize,...
            'FontName',FontName,...
            'Color','none',...
            'Units','in',...
            'xticklabel',{''},...
            'xtick',[],...
            'YTick',[],...
            'YTickLabel',{},...
            'YAxisLocation','left',...
            'Colormap',[r,g,b],...
            'Position',posfig{i,j});
        box(figs(i,j),'off');    
        hold(figs(i,j),'all');
    end
end

for j=1:Xnum
    x0=X0+spaceX*(j)+X_size*j-X_size*0.3;
    y0=Y0+spaceY+Y_size+0.05;
    posfig(2,j)={[x0 y0 X_size*0.3 Y_size*0.06]};
    figs(2,j)=axes('Parent',newfig,...
        'box','on',...
        'ZColor',fontcolor,'YColor',fontcolor,'XColor',fontcolor,...
        'LineWidth',linewidth,...
        'FontSize',fontsize,...
        'FontName',FontName,...
        'Units','in',...
        'xticklabel',{''},...
        'xtick',[],...
        'XColor','none',...
        'colormap',[r g b],...
        'yticklabel',{''},...
        'ytick',[],...
        'YColor','none',...
        'Position',posfig{2,j});
    box(figs(2,j),'off');    
    hold(figs(2,j),'all');
end



%% data loading
Tip_Response=0.0012e4; % V/T
DC_channel=2;
TF_x_channel=8;
TF_y_channel=10;
LIA_sensitivity=0.002;

directory=cd;
cutoff_i=regexp(directory,'codes and dat');
workingfolder=strcat(directory(1:cutoff_i+12));
cd(workingfolder)
addpath(genpath(strcat(workingfolder,'/Codes/PlotCodes/Figure 1')))
correctdir=strcat(workingfolder,'/Codes/PlotCodes/Figure 1/SXM/NbV10796002.sxm');
addpath(genpath(strcat(workingfolder,'/Codes/SxmToMatlab')))

sxmFile1 = sxm.load.loadProcessedSxM(correctdir);
header1=sxmFile1.header;
Scan_Pixels=sxmFile1.header.scan_pixels;
Scan_Range=sxmFile1.header.scan_range;
pixsize=Scan_Range(1)*1e6/Scan_Pixels(1); %in um    
DataDC=sxmFile1.channels(DC_channel).rawData;
DataTFx=sxmFile1.channels(TF_x_channel).rawData*sqrt(2); % multipling by sqrt(2) because of LIA measurements
DataTFy=sxmFile1.channels(TF_y_channel).rawData*sqrt(2); % multipling by sqrt(2) because of LIA measurements
x=linspace(0,Scan_Range(1)*10^6,Scan_Pixels(1)); %in um
y=linspace(0,Scan_Range(2)*10^6,Scan_Pixels(2)); %in um
[X,Y]=meshgrid(x,y);    
DataDC=flipud(DataDC)./Tip_Response;
DataTFx=flipud(DataTFx).*((LIA_sensitivity)/10)./Tip_Response;
DataTFy=flipud(DataTFy).*((LIA_sensitivity)/10)./Tip_Response;

% crop image
[~,indexcenter]=min(abs(Y(:,1)-18.5));
numberofpixcels=15/pixsize;
Y_Croped=Y(indexcenter-numberofpixcels/2:1:(indexcenter+numberofpixcels/2-1),1:30);
Y_Croped=Y_Croped-min(Y_Croped(:));
X_Croped=X(1:30,1:30);
DataDC_Croped=DataDC(indexcenter-numberofpixcels/2:1:(indexcenter+numberofpixcels/2-1),2:31);

%% ploting
% Color 

% Work
axes(figs(1,1))
surf(figs(1,1),X_Croped,Y_Croped,rot90(DataDC_Croped))
axis([min(X_Croped(:)) max(X_Croped(:)) min(Y_Croped(:)) max(Y_Croped(:)) min(DataDC_Croped(:)) max(DataDC_Croped(:))])

axis square
view(2)
shading interp

axes(figs(2,1))
box(figs(2,1),'on')
colorbar=[0 10;0 10];
surf(figs(2,1),-colorbar)
view(2)
shading interp
DeltaSignal=(max(DataDC_Croped(:))-min(DataDC_Croped(:)))*1e3; %convert to mT

textScolormap=text(figs(2,1),X_size*0.15,Y_size*0.06+0.1,strcat(num2str(round(DeltaSignal,1)),' mT'),'Units','in','Color','k','FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
B_DC_Text=text(figs(1,1),X_size*0.5,Y_size+0.2,'B_{DC}(r)','Units','in','Color','k','FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

% scale bar
axes(figs(1,1))

% Set the scale length and calculate pixel size
ScaleLength = 3; % in um
marg=0.1;
W=0.015; %width of scale bar in inch

% Layers
figPos=posfig{1,1};
ScaleLengthPx=ScaleLength/pixsize;
ScaleLengthIn=ScaleLengthPx*(X_size/size(Y(indexcenter-numberofpixcels/2:1:(indexcenter+numberofpixcels/2-1),1:30),1));
ScalePosition=[figPos(1)+marg*1.5 figPos(2)-0.15*X_size ScaleLengthIn W];
hThin = annotation('rectangle','Units','inches',...
    'Position',ScalePosition,...
    'color','none','FaceColor',"k");

% textScaleBar=annotation("textbox",'Position',[0.05 0.25 0 0],'String','0.5({\mum})')
% textScaleBar.FontSize=fontsize;
mar=0.13;
% c=text(figs(1,1),mar,Y_size-mar,'a','Units','in','Color',"w",'FontSize',12,'FontName',FontName);
% e=text(figs(1,2),mar,Y_size-mar,'b','Units','in','Color',"w",'FontSize',12,'FontName',FontName);
textScaleBar=text(figs(1,1),1*mar,-1.25*mar,'3 {\mum}','Units','in','Color',"k",'FontSize',fontsize,'FontName',FontName);

