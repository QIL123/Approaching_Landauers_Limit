%% Low dissipation vortex collection 

clear
close all

miccomp=1;% if working from microsoft computer 1 else mac

% adding all relvent folder and setting to run folder
directory=cd;
cutoff_i=regexp(directory,'codes and dat');
runfolder=directory(1:cutoff_i+12);
cd(runfolder)
    folder = runfolder+"/Codes/PlotCodes/Figure S1 - Phase reference"; 
    addpath(genpath(folder))
    folder = runfolder+"/Codes/SxmToMatlab";
    addpath(genpath(folder))    
    addpath(runfolder+"/Codes/PlotCodes")


% set figure
len=7; %cm
width=8.85; %cm

newfig=figure('NumberTitle', 'off', 'Name', 'Fit');
Position=[0.5 1.5 width len];
clf
set(newfig,'Units','centimeters')
set(newfig,'Position',Position,'Color',[1 1 1])
fontcolor='k';
linewidth=1;
fontsize=11;
FontName='Arial';


% plot a
Xnum=1; %axis in X
Ynum=2; %axis in Y
% spaceX=(width-Xnum*X_size)/(Xnum+1);
% spaceY=(len-Ynum*Y_size)/(Ynum+1);
spaceX=0;
spaceY=0;
X_size=7;
factor=0.4;
Y_size=X_size*factor;
X0=1.5; %general offset
Y0=1;%general offset
% [r,g,b]=Analyze_Support.Get_Gold();

for i=1:Ynum
    for j=1:Xnum
        x0=X0+spaceX*j+X_size*(j-1);
        y0=Y0+spaceY*i+Y_size*(i-1);
        posfig(i,j)={[x0 y0 X_size Y_size]};
        figs(i,j)=axes('Parent',newfig,...
            'ZColor',fontcolor,'YColor',fontcolor,'XColor',fontcolor,...
            'LineWidth',linewidth,...
            'FontSize',fontsize-1,...
            'FontName',FontName,...
            'Units','centimeters',...
            'Color','none',...
            'YAxisLocation','left',...
            'Position',posfig{i,j});
        box(figs(i,j),'on');    
        hold(figs(i,j),'all');
    end
end


%% Text
xlabel=text(figs(1,1),X_size/2,-0.8,'x ({\mum})','Units','centimeters','Rotation',0,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
YlabelinPhase=text(figs(1,1),-1.2,Y_size/2,'B^{oop}_{\Omega}(x) ({\muT})','Units','centimeters','Rotation',90,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
YlabeloopPhase=text(figs(2,1),-1.2,Y_size/2,'B^{ip,oop}_{\Omega}(x) ({\muT})','Units','centimeters','Rotation',90,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
% YlabelDC=text(figs(3,1),-1.2,Y_size/2,'B_{dc}(x) {mT}','Units','centimeters','Rotation',90,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

letterindex=0;
for j=Ynum:-1:1
    for i=1:Xnum
        letterindex=letterindex+1;
        text(figs(j,i),0.1,Y_size-0.25,char(96+letterindex),'Units','centimeter','Rotation',2,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName)
    end
end
%% Loading Data
% vortex 1 our guy 23.5

Tip_Response=0.0035e4*(20.844/14.581); % V/T
DC_channel=2;
TF_x_channel=8;
TF_y_channel=10;
LIA_sensitivity=[0.005 0.01 0.002 0.002];

Corrdir={};
correctdir{1}=strcat(runfolder,'/Codes\PlotCodes/Figure S1 - Phase reference/Phase_dat/NbD04777002.sxm'); % before phase correction
correctdir{2}=strcat(runfolder,'/Codes\PlotCodes/Figure S1 - Phase reference/Phase_dat/NbD04820002.sxm'); % after phase correction
correctdir{3}=strcat(runfolder,'/Codes\PlotCodes/Figure S1 - Phase reference/Phase_dat/NbD01212002.sxm'); % image showing a dissipative vortex- with In and out of phase and no biosavart for out of phase
correctdir{4}=strcat(runfolder,'/Codes\PlotCodes/Figure S1 - Phase reference/Phase_dat/NbD01212007.sxm'); % image showing a non dissipative vortex- with only In phase and no out of phase
Batchinfobeforerotation=readtable(strcat(runfolder,'/Codes\PlotCodes/Figure S1 - Phase reference/Phase_dat/Info_Batch_48.txt'));
phasebeforerotation=Batchinfobeforerotation.Phase(5);
frequency=Batchinfobeforerotation.Frequency(5);
Batchinfoafterrotation=readtable(strcat(runfolder,'/Codes\PlotCodes/Figure S1 - Phase reference/Phase_dat/Info_Batch_49.txt'));
Phaseafterrotation=Batchinfoafterrotation.Phase(5);

X={};
Y={};
DataDC={};
DataIP={};
DataOOP={};
for i=1:length(correctdir)
    sxmFile1 = sxm.load.loadProcessedSxM(correctdir{i});
    header1=sxmFile1.header;
    Scan_Pixels=sxmFile1.header.scan_pixels;
    Scan_Range=sxmFile1.header.scan_range;
    pixsize=Scan_Range(1)*1e6/Scan_Pixels(1); %in um    
    DataDC{i}=sxmFile1.channels(DC_channel).rawData;
    DataIP{i}=sxmFile1.channels(TF_x_channel).rawData*sqrt(2); % multipling by sqrt(2) because of LIA measurements
    DataOOP{i}=sxmFile1.channels(TF_y_channel).rawData*sqrt(2); % multipling by sqrt(2) because of LIA measurements
    x{i}=linspace(0,Scan_Range(1)*10^6,Scan_Pixels(1)); %in um
    y{i}=linspace(0,Scan_Range(2)*10^6,Scan_Pixels(2)); %in um
    [X,Y]=meshgrid(x,y);    
    DataDC{i}=flipud(DataDC{i})./Tip_Response;
    DataIP{i}=flipud(DataIP{i}).*((LIA_sensitivity(i))/10)./Tip_Response;
    DataOOP{i}=flipud(DataOOP{i}).*((LIA_sensitivity(i))/10)./Tip_Response;
    DataDCAV{i}=mean(DataDC{i});
    DataIPAV{i}=mean(DataIP{i});
    DataOOPAV{i}=mean(DataOOP{i});
end



%% plotting
axes(figs(1,1))
plot(x{1},DataOOPAV{1}-mean(DataOOPAV{1}),'LineWidth',1.5)
hold on
plot(x{2},DataOOPAV{2}-mean(DataOOPAV{2}),'LineWidth',1.5)
axis([min(x{2}) max(x{2}) min(DataOOPAV{1}-mean(DataOOPAV{1}))+min(DataOOPAV{1}-mean(DataOOPAV{1}))*0.2 max(DataOOPAV{1}-mean(DataOOPAV{1}))+max(DataOOPAV{1}-mean(DataOOPAV{1}))*0.2])
yticks([-1 0 1]*1e-7)
yticklabels(string(round([-1 0 1]*1e-7*1e6,1)))

colors1=colororder;

axes(figs(2,1))
plot(x{1},DataIPAV{1}-mean(DataIPAV{1}),'LineWidth',1.5)
hold on
plot(x{2},DataIPAV{2}-mean(DataIPAV{2}),'LineWidth',1.5)
plot(x{1},DataOOPAV{1}-mean(DataOOPAV{1}),'Color',colors1(1,:),'LineWidth',1.5, 'LineStyle','--')
plot(x{2},DataOOPAV{2}-mean(DataOOPAV{2}),'Color',colors1(2,:),'LineWidth',1.5, 'LineStyle','--')
xticks([])
axis([min(x{2}) max(x{2}) min(DataIPAV{2}-mean(DataIPAV{2}))+min(DataIPAV{2}-mean(DataIPAV{2}))*0.1 max(DataIPAV{2}-mean(DataIPAV{2}))+max(DataIPAV{2}-mean(DataIPAV{2}))*0.1])
yticks([-5 0 5]*1e-5)
yticklabels(string(round([-5 0 5]*1e-5*1e6,1)))

phase1=text(figs(1,1),X_size-1.7,Y_size-0.3,"{\phi}="+num2str((round(phasebeforerotation,1))),'Units','centimeters','Rotation',0,'Color',colors1(1,:),'FontSize',fontsize-1,'FontName',FontName);
phase2=text(figs(1,1),X_size-1.7,Y_size-0.7,"{\phi}="+num2str((round(Phaseafterrotation,2))),'Units','centimeters','Rotation',0,'Color',colors1(2,:),'FontSize',fontsize-1,'FontName',FontName);

figs(2,1)
legend('','B^{ip}_{\Omega}(x)','','B^{oop}_{\Omega}(x)','Box','off','Location', 'Best')


