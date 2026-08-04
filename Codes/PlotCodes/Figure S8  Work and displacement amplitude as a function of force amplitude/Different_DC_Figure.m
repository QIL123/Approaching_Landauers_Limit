%% Figure 1 presentation 

clear
close all


% set figure
len=13; %cm
width=8.85; %cm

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
X0=1.4; %general offset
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
            'Position',posfig{i,j});
        box(figs(i,j),'on');    
        hold(figs(i,j),'all');
    end
end

%% Text
ylabelWork=text(figs(2,1),-1.1,posfig{1,1}(4)/2,'Work (zJ)','Units','centimeter','Rotation',90,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
ylabelX_IP=text(figs(1,1),-1.1,posfig{1,1}(4)/2,'l_{\Omega} (nm)','Units','centimeter','Rotation',90,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

xlabel=text(figs(1,1),posfig{1,1}(3)/2,-1,'F_{\Omega} (fN)','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

%TitleLow=text(figs(2,1),posfig{2,1}(3)/2,posfig{2,1}(4)*1.15,'DC_Dependance','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
b=text(figs(1,1),0.15,Y_size-0.3,'b','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName);
a=text(figs(2,1),0.15,Y_size-0.3,'a','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName);
%% data loading

% Vdc=1.972
directory=cd;
cutoff_i=regexp(directory,'codes and dat');
correctdir=strcat(directory(1:cutoff_i+12),'/Data/DC_vortex_tilts/AnalyzedBatch/Batch9plotData.mat');
load(correctdir)

Force1_9=Fac;
Work1_9=Work;
Oschillation_Amplitude1_9=AmplitudeSum;
Vdc_1_9=Vdc;
Frequency_1_9=Frequency;

% Vdc=2
correctdir=strcat(directory(1:cutoff_i+12),'/Data/DC_vortex_tilts/AnalyzedBatch/Batch10plotData.mat');
load(correctdir)

Force2=Fac;
Work2=Work;
Oschillation_Amplitude2=AmplitudeSum;
Vdc_2=Vdc;
Frequency_2=Frequency;

% Vdc=2.09
correctdir=strcat(directory(1:cutoff_i+12),'/Data/DC_vortex_tilts/AnalyzedBatch/Batch11plotData.mat');
load(correctdir)

Force2_09=Fac;
Work2_09=Work;
Oschillation_Amplitude2_09=AmplitudeSum;
Vdc_2_09=Vdc;
Frequency_2_09=Frequency;

V_dc=[Vdc_1_9,Vdc_2,Vdc_2_09];
Resistor=1050;
DistanceFromBridgeCenter=200e-9;

[Fdc,Idc]=ForceCalculator(V_dc,Resistor,DistanceFromBridgeCenter,0);
Fdc=abs(round(Fdc*1e15-Fdc(3)*1e15));

%% ploting
% Color 
[colors]=PlotColorGen(3,1)

% Work
axes(figs(2,1))
plot(Force1_9*1e15,abs(Work1_9*1e21),'.','MarkerSize',12,'color',colors(1,:))
hold on
plot(Force2*1e15,abs(Work2*1e21),'.','MarkerSize',12,'color',colors(2,:))
plot(Force2_09*1e15,abs(Work2_09*1e21),'.','MarkerSize',12,'color',colors(3,:))
text(figs(2,1),X_size*0.85,1.3,'DC tilt force', 'Color', 'k', 'FontSize', fontsize-1, 'FontName', FontName,'Units','centimeters','HorizontalAlignment', 'center');

for i = 1:length(Fdc)
    text(figs(2,1),X_size*0.85,1.3-i*0.3,strcat(string(Fdc(i)),' fN'), 'Color', colors(i, :), 'FontSize', fontsize-2, 'FontName', FontName,'Units','centimeters','HorizontalAlignment', 'center');
end

ylim([min(abs(Work1_9*1e21))-max(abs(Work1_9*1e21))*0.02 max(abs(Work1_9*1e21))+max(abs(Work1_9*1e21))*0.05])
xlim([min(abs(Force2_09*1e15))-max(abs(Force1_9*1e15))*0.02 max(abs(Force1_9*1e15))+max(abs(Force1_9*1e15))*0.02])

% Oscillation Amplitude
axes(figs(1,1))
plot(Force1_9*1e15,Oschillation_Amplitude1_9*1e9,'.','MarkerSize',12,'color',colors(1,:))
hold on
plot(Force2*1e15,Oschillation_Amplitude2*1e9,'.','MarkerSize',12,'color',colors(2,:))
plot(Force2_09*1e15,Oschillation_Amplitude2_09*1e9,'.','MarkerSize',12,'color',colors(3,:))
yticks([0 10 20])
ylim([0 max(Oschillation_Amplitude2_09*1e9)+max(Oschillation_Amplitude2_09*1e9)*0.03])
xticks([40 100 160])
xticklabels({'40' '100' '160'})
xlim([min(abs(Force2_09*1e15))-max(abs(Force1_9*1e15))*0.02 max(abs(Force1_9*1e15))+max(abs(Force1_9*1e15))*0.02])
