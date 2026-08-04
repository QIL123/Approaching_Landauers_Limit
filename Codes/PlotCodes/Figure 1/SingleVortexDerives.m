clear all
close all
clc

%%
% set figure
len=5.3; %in
width=8.5; %in

newfig=figure('NumberTitle', 'off', 'Name', 'Fit');
Position=[0.5 0.5 width len];
clf
set(newfig,'Units','in')
set(newfig,'Position',Position,'Color',[1 1 1])
fontcolor='k';
linewidth=1;
linewidth_curve=2;
fontsize=12;
FontName='Arial';

[r,g,b]=Analyze_Support.Get_Gold();

% plot a
Xnum=4; %axis in X
Ynum=1; %axis in Y
spaceX=0.05;
spaceY=0.5;
X_size=2;
factor=1;
Y_size=X_size*factor;
X0=0; %general offset
Y0=0.4;%general offset
posfig=cell(4,Xnum);
figs=gobjects(4,Xnum);

for i=[1,3]
    for j=1:Xnum
        x0=X0+spaceX*j+X_size*(j-1);
        y0=Y0+spaceY*(i/2+0.5-1)+Y_size*(i/2+0.5-1);
        posfig(i,j)={[x0 y0 X_size Y_size]};
        figs(i,j)=axes('Parent',newfig,...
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
            'Position',posfig{i,j});
        box(figs(i,j),'off');    
        hold(figs(i,j),'all');
    end
end
for i=[2,4]
    for j=1:Xnum
    x0=X0+spaceX*(j)+X_size*j-X_size*0.3;
    y0=Y0+spaceY*(i/2-1)+Y_size*(i/2)+0.05;
    posfig(i,j)={[x0 y0 X_size*0.3 Y_size*0.06]};
    figs(i,j)=axes('Parent',newfig,...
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
        'Position',posfig{i,j});
    box(figs(i,j),'off');    
    hold(figs(i,j),'all');
    end
end

%% loading Data

Tip_Response=0.0012e4; % V/T
DC_channel=2;
TF_x_channel=8;
TF_y_channel=10;
LIA_sensitivity=0.002;

directory=cd;
cutoff_i=regexp(directory,'codes and dat');
runfolder=directory(1:cutoff_i+12);
cd(runfolder)
folder = runfolder+"/Codes/SxmToMatlab"; 
addpath(genpath(folder))
addpath(genpath(runfolder+"/Codes/PlotCodes/Figure 1"))
Avrnum=12;
for i=1:Avrnum
    imagenum=string(10507+i);
    correctdir{i}=strcat(runfolder,'/Data/Vortex_8/SXM/NbV',imagenum,'002.sxm');
    sxmFile{i} = sxm.load.loadProcessedSxM(correctdir{i});
    DataDC1{i}=sxmFile{i}.channels(DC_channel).rawData;
end
DataDC=zeros(size(DataDC1{1}));
for i=1:Avrnum
    DataDC=DataDC+DataDC1{i};
end
DataDC=DataDC/Avrnum;

header1=sxmFile{1}.header;
Scan_Pixels=sxmFile{1}.header.scan_pixels;
Scan_Range=sxmFile{1}.header.scan_range;
pixsize=Scan_Range(1)*1e6/Scan_Pixels(1); %in um    

DataTFx=sxmFile{1}.channels(TF_x_channel).rawData*sqrt(2); % multipling by sqrt(2) because of LIA measurements
DataTFy=sxmFile{1}.channels(TF_y_channel).rawData*sqrt(2); % multipling by sqrt(2) because of LIA measurements
x=linspace(0,Scan_Range(1)*10^6,Scan_Pixels(1)); %in um
y=linspace(0,Scan_Range(2)*10^6,Scan_Pixels(2)); %in um
[X,Y]=meshgrid(x,y);    
DataDC=flipud(DataDC)./Tip_Response;
DataTFx=flipud(DataTFx).*((LIA_sensitivity)/10)./Tip_Response;
DataTFy=flipud(DataTFy).*((LIA_sensitivity)/10)./Tip_Response;

% calculte the oschillation
[dxx,dyx,Cx,dxy,dyy,Cy,dDataDCx,dDataDCy]=get_Vortex_vibration_Channel_dependent(DataDC,DataTFx,DataTFy,x,y,0,0,'NbV10014002',0,0);

AmplitudeofOschillationuofPhase=sqrt(dxy^2+dyy^2);
AngleofOutofPhase=atan(dyy/dxy); 
AmplitudeofOschillationinPhase=sqrt(dxx^2+dyx^2);
AngleofInPhase=atan(dyx/dxx);

%calulate Work
Resistor=1e3; %ohm
DistanceFromBridgeCenter=250e-9; %m
Vrms=0.5; % V
Frequency=19013; % Hz
[Work,Fac,Iac]=EnergyCalculator(Vrms,Resistor,DistanceFromBridgeCenter,dyy);
crop_i=0;
dBlip=dDataDCx*dxx+dDataDCy*dyx;
dBloop=dDataDCx*dxy+dDataDCy*dyy;

XPlot=X(1:end-crop_i,1:end-crop_i);
YPlot=Y(1:end-crop_i,1:end-crop_i);
DataDC=(DataDC(1:end-crop_i,1:end-crop_i)-min(min(DataDC(1:end-crop_i,1:end-crop_i))))*1e6;
DeltaMDC=max(DataDC(:))-min(DataDC(:));
DataTFx=(DataTFx(1:end-crop_i,1:end-crop_i)-min(min(DataTFx(1:end-crop_i,1:end-crop_i))))*1e6;
DeltaMTFx=max(DataTFx(:))-min(DataTFx(:));
DataTFy=(DataTFy(1:end-crop_i,1:end-crop_i)-min(min(DataTFy(1:end-crop_i,1:end-crop_i))))*1e6;
DeltaMTFy=max(DataTFy(:))-min(DataTFy(:));
dDataDCx=(dDataDCx(1:end-crop_i,1:end-crop_i)-min(min(dDataDCx(1:end-crop_i,1:end-crop_i))))*1e-3;
DeltadDataDCx=max(dDataDCx(:))-min(dDataDCx(:));
dDataDCy=(dDataDCy(1:end-crop_i,1:end-crop_i)-min(min(dDataDCy(1:end-crop_i,1:end-crop_i))))*1e-3;
DeltadDataDCy=max(dDataDCy(:))-min(dDataDCy(:));
dBlip=(dBlip(1:end-crop_i,1:end-crop_i)-min(min(dBlip(1:end-crop_i,1:end-crop_i))))*1e6;
DeltaddBlip=max(dBlip(:))-min(dBlip(:));
dBloop=(dBloop(1:end-crop_i,1:end-crop_i)-min(min(dBloop(1:end-crop_i,1:end-crop_i))))*1e6;
DeltaddBloop=max(dBloop(:))-min(dBloop(:));

%%

axes(figs(1,1))
box(figs(1,1),'off')
surf(figs(1,1),XPlot,YPlot,DataDC)
axis([min(XPlot(:)) max(XPlot(:)) min(YPlot(:)) max(YPlot(:)) 0 DeltaMDC])
view(2)
shading interp
axis square

axes(figs(1,2))
box(figs(1,2),'off')
surf(figs(1,2),XPlot,YPlot,DataTFx)
axis([min(XPlot(:)) max(XPlot(:)) min(YPlot(:)) max(YPlot(:)) 0 DeltaMTFx])
view(2)
shading interp
axis square

axes(figs(1,3))
box(figs(1,3),'off')
surf(figs(1,3),XPlot,YPlot,DataTFy)
axis([min(XPlot(:)) max(XPlot(:)) min(YPlot(:)) max(YPlot(:)) 0 DeltaMTFy])
shading interp
axis square

axes(figs(1,4))
box(figs(1,4),'off')
surf(figs(1,4),XPlot,YPlot,dDataDCx)
axis([min(XPlot(:)) max(XPlot(:)) min(YPlot(:)) max(YPlot(:)) 0 DeltadDataDCy])
shading interp
axis square

axes(figs(3,1))
box(figs(3,1),'off')
surf(figs(3,1),XPlot,YPlot,dDataDCy)
axis([min(XPlot(:)) max(XPlot(:)) min(YPlot(:)) max(YPlot(:)) 0 DeltadDataDCy])
shading interp
axis square

axes(figs(3,2))
box(figs(3,2),'off')
surf(figs(3,2),XPlot,YPlot,dBlip)
axis([min(XPlot(:)) max(XPlot(:)) min(YPlot(:)) max(YPlot(:)) 0 DeltaMTFx])
shading interp
axis square

axes(figs(3,3))
box(figs(3,3),'off')
surf(figs(3,3),XPlot,YPlot,dBloop)
axis([min(XPlot(:)) max(XPlot(:)) min(YPlot(:)) max(YPlot(:)) 0 DeltaMTFy])
shading interp
axis square

colorbar=[0 10;0 10];
for i=1:Xnum
    axes(figs(2,i))
    box(figs(2,i),'on')
    surf(figs(2,i),-colorbar)
    view(2)
    shading interp
end

for i=1:Xnum-1
    axes(figs(4,i))
    box(figs(4,i),'on')
    surf(figs(4,i),-colorbar)
    view(2)
    shading interp
end
%% ploting scale bar

ScaleLength=0.3; %in um
marg=0.1;
W=0.015; %width of scale bar in inch

% Layers
figPos=posfig{1,1};
ScaleLengthPx=ScaleLength/pixsize;
ScaleLengthIn=ScaleLengthPx*(X_size/(size(X,1)-crop_i));
ScalePosition=[figPos(1)+marg*1.5 figPos(2)-0.15*X_size ScaleLengthIn W];
hThin = annotation('rectangle','Units','inches',...
    'Position',ScalePosition,...
    'color','none','FaceColor',"k");

% textScaleBar=annotation("textbox",'Position',[0.05 0.25 0 0],'String','0.5({\mum})')
% textScaleBar.FontSize=fontsize;
mar=0.13;
% c=text(figs(1,1),mar,Y_size-mar,'a','Units','in','Color',"w",'FontSize',12,'FontName',FontName);
% e=text(figs(1,2),mar,Y_size-mar,'b','Units','in','Color',"w",'FontSize',12,'FontName',FontName);
textScaleBar=text(figs(1,1),1*mar,-1.25*mar,'0.3 {\mum}','Units','in','Color',"k",'FontSize',fontsize,'FontName',FontName);

%% ploting text
textScolormap1=text(figs(2,1),X_size*0.15,Y_size*0.06+0.1,strcat(num2str(round(DeltaMDC)),' {\mu}T'),'Units','in','Color','k','FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
textScolormap2=text(figs(2,2),X_size*0.15,Y_size*0.06+0.1,strcat(num2str(round(DeltaMTFx)),' {\mu}T'),'Units','in','Color','k','FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
textScolormap3=text(figs(2,3),X_size*0.15,Y_size*0.06+0.1,strcat(num2str(round(DeltaMTFy)),' {\mu}T'),'Units','in','Color','k','FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
textScolormap4=text(figs(2,4),X_size*0.15,Y_size*0.06+0.1,strcat(num2str(round(DeltadDataDCy,2)),' {\mu}T/nm'),'Units','in','Color','k','FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
textScolormap5=text(figs(4,1),X_size*0.15,Y_size*0.06+0.1,strcat(num2str(round(DeltadDataDCy,2)),' {\mu}T/nm'),'Units','in','Color','k','FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
textScolormap6=text(figs(4,2),X_size*0.15,Y_size*0.06+0.1,strcat(num2str(round(DeltaMTFx)),' {\mu}T'),'Units','in','Color','k','FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
textScolormap7=text(figs(4,3),X_size*0.15,Y_size*0.06+0.1,strcat(num2str(round(DeltaMTFy)),' {\mu}T'),'Units','in','Color','k','FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

B_DC_Text=text(figs(1,1),X_size*0.5,Y_size+0.2,'B_{DC}(r)','Units','in','Color','k','FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
B_ip_Text=text(figs(1,2),X_size*0.5,Y_size+0.2,'B_{\Omega}^{ip}(r)','Units','in','Color','k','FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
B_oop_Text=text(figs(1,3),X_size*0.5,Y_size+0.2,'B_{\Omega}^{oop}(r)','Units','in','Color','k','FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

%% ploting and saving each surface separatly
SurfaceMatrix={DataDC,DataTFx,DataTFy,dDataDCx,dDataDCy,dBlip,dBloop};
limits=[DeltaMDC DeltaMTFx DeltaMTFy DeltadDataDCy DeltadDataDCy DeltaMTFx DeltaMTFy];
texts={strcat(num2str(round(DeltaMDC)),' {\mu}T'),strcat(num2str(round(DeltaMTFx)),' {\mu}T'),strcat(num2str(round(DeltaMTFy)),' {\mu}T'),strcat(num2str(round(DeltadDataDCy,1)),' {\mu}T/nm'),strcat(num2str(round(DeltadDataDCy,1)),' {\mu}T/nm'),strcat(num2str(round(DeltaMTFx)),' {\mu}T'),strcat(num2str(round(DeltaMTFy)),' {\mu}T')};
x0=0.05;
x01=x0+X_size-X_size*0.3;
y01=Y0+Y_size+0.05;
for i=1:7
    newfig1=figure('NumberTitle',10+i);
    Position=[0.5+i 0.5 X_size Y_size];
    set(newfig1,'Units','in')
    set(newfig1,'Position',Position,'Color',[1 1 1])
    posfig(1,1)={[0 0 X_size Y_size]};
    figs(1,1)=axes('Parent',newfig1,...
        'ZColor','none','YColor','none','XColor','none',...
        'Color','none',...
        'Units','in',...
        'xticklabel',{''},...
        'xtick',[],...
        'colormap',[r g b],...            
        'yticklabel',{''},...
        'ytick',[],...
        'Position',posfig{1,1});
    box(figs(1,1),'off');    
    hold(figs(1,1),'all');
    surf(XPlot,YPlot,SurfaceMatrix{i})
    view(2)
    shading interp
    data=SurfaceMatrix{i};
    axis([min(XPlot(:)) max(XPlot(:)) min(YPlot(:)) max(YPlot(:)) 0 limits(i)])
    
    % color bar
    posfig(1,2)={[x01 y01 X_size*0.3 Y_size*0.06]};
    figs(1,2)=axes('Parent',newfig1,...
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
        'Position',posfig{1,2});
    box(figs(1,2),'off');    
    hold(figs(1,2),'all');

    surf(figs(1,2),-colorbar);view(2);shading interp
    textScolormaps=text(figs(1,2),X_size*0.15,Y_size*0.06+0.1,texts{i},'Units','in','Color','k','FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

    % scale bar
    ScaleLength=0.3; %in um
    marg=0.1;
    W=0.015; %width of scale bar in inch
    % Layers
    figPos=posfig{1,1};
    ScaleLengthPx=ScaleLength/pixsize;
    ScaleLengthIn=ScaleLengthPx*(X_size/(size(X,1)-crop_i));
    ScalePosition=[figPos(1)+marg*1.5 figPos(2)-0.15*X_size ScaleLengthIn W];
    hThin = annotation('rectangle','Units','inches',...
        'Position',ScalePosition,...
        'color','none','FaceColor',"k");
    mar=0.13;
    textScaleBar=text(figs(1,1),1*mar,-1.25*mar,'0.3 {\mum}','Units','in','Color',"k",'FontSize',fontsize,'FontName',FontName);
    
    imagewd = gcf;
    figname=runfolder+"/Codes/PlotCodes/Figure 1/pane"+num2str(i)+".jpg";
    exportgraphics(imagewd,figname,'Resolution',300)
end

