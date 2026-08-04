%% Figure 1 presentation 

clear
close all


% set figure
len=13; %cm
width=8.9; %cm

newfig=figure('NumberTitle', 'off', 'Name', 'Fit');
Position=[0.52 1.04 width len];
clf
set(newfig,'Units','centimeter')
set(newfig,'Position',Position,'Color',[1 1 1],'papersize',[width len]/2.54)
fontcolor=[1 1 1]*0;
linewidth=1;
linewidth_curve=1;
fontsize=11;
FontName='Arial';
Multiplyer3Layer=6;

%Multiplyer6Layer=2;


% plot a
Xnum=1; %axis in X
Ynum=2; %axis in Y
% spaceX=(width-Xnum*X_size)/(Xnum+1);
% spaceY=(len-Ynum*Y_size)/(Ynum+1);
spaceX=0;
spaceY=0;
X_size=7;
factor=0.7;
Y_size=X_size*factor;
X0=1.6; %general offset
Y0=1.5;%general offset

% posfig=[spaceX spaceY X_size  Y_size];
for i=1:Ynum
    for j=1:Xnum
        x0=X0+spaceX*j+X_size*(j-1);
        y0=Y0+spaceY*i+Y_size*(i-1);
        posfig(i,j)={[x0 y0 X_size Y_size]};
        figs(i,j)=axes('Parent',newfig,...
            'ZColor',fontcolor,'YColor',fontcolor,'XColor',fontcolor,...
            'LineWidth',linewidth,...
            'FontSize',fontsize,...
            'FontName',FontName,...
            'Color','none',...
            'Units','centimeter',...
            'xticklabel',{''},...
            'xtick',[],...
            'YAxisLocation','left',...
            'XScale','log',...
            'YScale','log',...
            'Position',posfig{i,j});
        box(figs(i,j),'on');    
        hold(figs(i,j),'all');
    end
end

%% Text
ylabelWork=text(figs(2,1),-1.25,posfig{1,1}(4)/2,'Work (J)','Units','centimeter','Rotation',90,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
ylabelX_IP=text(figs(1,1),-1.25,posfig{1,1}(4)/2,'l_{\Omega} (m)','Units','centimeter','Rotation',90,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

xlabel=text(figs(1,1),posfig{1,1}(3)/2,-1,'\Omega/2{\pi} (kHz)','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

%Title=text(figs(2,1),posfig{2,1}(3)/2,posfig{2,1}(4)*1.15,'Sa','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

b=text(figs(1,1),0.1,0.3,'b','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName);
a=text(figs(2,1),0.1,0.3,'a','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName);
%% data loading

% Tilted Well
directory=cd;
cutoff_i=regexp(directory,'codes and dat');
runfolder=directory(1:cutoff_i+12);
cd(runfolder)
correctdir=strcat(directory(1:cutoff_i+12),'/Data/TiltedVortex/AnalyzedBatch/Batch117plotData_2.mat');
load(correctdir)

ForceTilted=FacCorrected;
WorkTilted=WorkCorrected;
Oschillation_AmplitudeTilted=AmplitudeSumCorrected;
Vdc_Tilted=Vdc;
Frequency_Tilted=freqCorrected;

% Dissipative well
correctdir=strcat(directory(1:cutoff_i+12),'/Data/TiltedVortex/AnalyzedBatch/Batch116plotData_2.mat');
load(correctdir)

Force_Disspative=FacCorrected;
Work_Disspative=WorkCorrected;
Oschillation_Amplitudee_Disspative=AmplitudeSumCorrected;
Vdc_Disspative=Vdc;
Frequency_Disspative=freqCorrected;

[~,indices]=find(Force_Disspative==ForceTilted(1));
Work_Disspative=Work_Disspative(:,indices(1));
Oschillation_Amplitudee_Disspative=Oschillation_Amplitudee_Disspative(:,indices(1));
Frequency_Disspative=Frequency_Disspative(:,indices(1));
deltaVtilted=abs(Vdc_Tilted(1)-Vdc_Disspative(2));
DistanceFromBridgeCenter=580e-9;
Resistor=1e3;

folder = runfolder+"/Codes/PlotCodes/Figure S4 - Work and displacement amplitude for a well in a dissipative balanced"; 
addpath(genpath(folder))
addpath(runfolder+"/Codes/PlotCodes")


[Fdc,~]=ForceCalculator(deltaVtilted,Resistor,DistanceFromBridgeCenter,0);
%% ploting
% Color 
[colors]=PlotColorGen(2,1);

% Work
axes(figs(2,1))
loglog(Frequency_Tilted*1e-3,abs(WorkTilted),'.','MarkerSize',12,'color',colors(1,:))
hold on
plot(Frequency_Disspative*1e-3,abs(Work_Disspative),'.','MarkerSize',12,'color',colors(2,:))
%legend(["V_{dc}="+num2str(round(Vdc_Tilted(1),2))+ " V","V_{dc}="+num2str(round(Vdc_Disspative(1),2))+ " V"],'Location','best','box','off','FontSize',fontsize-1,'FontName',FontName)
yticks([1e-25 1e-24 1e-23 1e-22 1e-21 1e-20 1e-19])
ylim([0 max(abs(Work_Disspative))+max(abs(Work_Disspative))*0.02])
xlim([0.1 150])
legend1=["Tilted double-well F_{DC}="+round(Fdc*1e15)+" fN","Symmetric double-well F_{DC}=0 fN"];
for i = 1:2
    text(figs(2,1),X_size*0.05,Y_size-0.5-i*0.5,legend1(i), 'Color', colors(i, :), 'FontSize', fontsize-2, 'FontName', FontName,'Units','centimeters');
end

% Oscillation Amplitude
axes(figs(1,1))
plot(Frequency_Tilted*1e-3,Oschillation_AmplitudeTilted,'.','MarkerSize',12,'color',colors(1,:))
hold on
plot(Frequency_Disspative*1e-3,Oschillation_Amplitudee_Disspative,'.','MarkerSize',12,'color',colors(2,:))
yticks([1e-10 1e-9 1e-8 1e-7])
ylim([0 max(Oschillation_Amplitudee_Disspative)+max(Oschillation_Amplitudee_Disspative)*0.03])
xticks([0.1 1 10 100])
xticklabels({'10^{-1}' '10^{0}' '10^{1}' '10^{2}'})
xlim([0.1 150])
