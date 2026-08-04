%% Low dissipation vortex collection 

clear

wantedfreqLow=150e3; %cutoff frequency for low disssipation vortex
fitcurvecolor='k'; %[27 120 55]/256
numberoffitparameters=1;
% set figure
len=13; %cm
width=8.85; %cm

newfig=figure('NumberTitle', 'off', 'Name', 'Fit');
Position=[0.5 1.5 width len];
clf
set(newfig,'Units','centimeters')
set(newfig,'Position',Position,'Color',[1 1 1])
fontcolor='k';
linewidth=1;
linewidth_curve=1.5;
fontsize=11;
FontName='Arial';


% plot a
Xnum=1; %axis in X
Ynum=2; %axis in Y
% spaceX=(width-Xnum*X_size)/(Xnum+1);
% spaceY=(len-Ynum*Y_size)/(Ynum+1);
spaceX=0;
spaceY=1.5;
X_size=width/Xnum-spaceX-2.04;
factor=0.7;
Y_size=X_size*factor;
X0=1.75; %general offset
Y0=0;%general offset
SpaceYLines=2.5;
% posfig=[spaceX spaceY X_size  Y_size];
seperationbetween12=0.4;

for i=1:Ynum
    for j=1:Xnum
        if j<3
            x0=X0+spaceX*j+X_size*(j-1);
        else
            x0=X0+spaceX*j+X_size*(j-1)+seperationbetween12;
        end
        y0=Y0+spaceY*i+Y_size*(i-1);

        posfig(i,j)={[x0 y0 X_size Y_size]};
        figs(i,j)=axes('Parent',newfig,...
            'ZColor',fontcolor,'YColor',fontcolor,'XColor',fontcolor,...
            'LineWidth',linewidth,...
            'FontSize',fontsize-1,...
            'FontName',FontName,...
            'Units','centimeters',...
            'XScale','log',...
            'YScale','log',...
            'xticklabel',{''},...
            'xtick',[],...
            'yticklabel',{''},...
            'ytick',[],...
            'Color','none',...                
            'YAxisLocation','left',...
            'Position',posfig{i,j});
        box(figs(i,j),'on');    
        hold(figs(i,j),'all');
    end
end


%% Text
ylabelWork=text(figs(1,1),-1.4,Y_size/2,'Work (J)','Units','centimeters','Rotation',90,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')
xlabelLow=text(figs(1,1),X_size/2,-1,'\Omega/2{\pi} (kHz)','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
text(figs(1,1),-posfig{2,1}(3)*0.2,posfig{2,1}(4)*1 ,'b','Units','centimeter','Color',fontcolor,'FontSize',fontsize-1,'FontName',FontName,'horizontalalignment','center');
text(figs(2,1),-posfig{1,1}(3)*0.2,posfig{1,1}(4)*1 ,'a','Units','centimeter','Color',fontcolor,'FontSize',fontsize-1,'FontName',FontName,'horizontalalignment','center');


%% Loading Data
% vortex 1 our guy 23.5

directory=cd;
cutoff_i=regexp(directory,'codes and dat');
runfolder=directory(1:cutoff_i+12);
cd(runfolder)


    load(runfolder+"/Codes/ErrorEst/ErrorEstimation.mat")
    folder = runfolder+"/Codes/PlotCodes/Figure 6"; 
    addpath(genpath(folder))
    addpath(runfolder+"/Codes/PlotCodes")
    correctdir={};
    Freqs={};
    Amplitude_Sum={};
    Forces={};
    Work={};
    % Simultion double well 3 Landauer
    correctdir{5}=strcat(runfolder,'/Codes/PlotCodes/Figure 6/Simulation_results/resultsV7_3.mat');
    correctdir{7}=strcat(runfolder,'/Codes/PlotCodes/Figure 6/Simulation_results/resultsV7_4.mat');
    correctdir{8}=strcat(runfolder,'/Codes/PlotCodes/Figure 6/Simulation_results/resultsV7_1.mat');
    % Simulation double well 4 Landauer
    correctdir{6}=strcat(runfolder,'/Codes/PlotCodes/Figure 6/Simulation_results/resultsV7_2.mat');
    % simulation double well 3
    correctdir{1}=strcat(runfolder,'/Codes/PlotCodes/Figure 6/Simulation_results/resultsV5_14.mat'); % low dissipation
    correctdir{2}=strcat(runfolder,'/Codes/PlotCodes/Figure 6/Simulation_results/resultsV5_13.mat'); % low dissipation
    correctdir{3}=strcat(runfolder,'/Codes/PlotCodes/Figure 6/Simulation_results/resultsV5_8.mat'); % low dissipation
    correctdir{9}=strcat(runfolder,'/Codes/PlotCodes/Figure 6/Simulation_results/resultsV5_21.mat'); % low dissipation

    % simulation double well 4
    correctdir{4}=strcat(runfolder,'/Codes/PlotCodes/Figure 6/Simulation_results/resultsV5_10.mat'); % low dissipation


for i=1:length(correctdir)
    [Freqsraw{i},Amplitude_Sumraw{i},Forcesraw{i},Workraw{i},rk_input{i},Upot{i}]=batchloadsimulation(correctdir{i});
end

[Freqs{1},Amplitude_Sum{1},Forces{1},Work{1}]=OrganizeData(Freqsraw,Amplitude_Sumraw,Forcesraw,Workraw,1:2);


Freqs{1}=[Freqsraw{9} Freqs{1} Freqsraw{3}];
Amplitude_Sum{1}=[Amplitude_Sumraw{9};Amplitude_Sum{1}(:,end);Amplitude_Sumraw{3}(:,end)]*1e-9;
Work{1}=[Workraw{9};Work{1}(:,end);Workraw{3}(:,end)]*1e-21/4;
Forces{1}=Forces{1}*1e-12;



Freqs{2}=[Freqsraw{7} Freqsraw{5}];
Amplitude_Sum{2}=[Amplitude_Sumraw{7};Amplitude_Sumraw{5}]*1e-9;
Work{2}=[Workraw{7};Workraw{5}]*1e-21;
Forces{2}=Forcesraw{5}*1e-12;

Freqs{3}=Freqsraw{4};
Amplitude_Sum{3}=Amplitude_Sumraw{4}*1e-9;
Work{3}=Workraw{4}*1e-21/4;
Forces{3}=Forcesraw{4}*1e-12;

Freqs{4}=Freqsraw{6};
Amplitude_Sum{4}=Amplitude_Sumraw{6}*1e-9;
Work{4}=Workraw{6}*1e-21;
Forces{4}=Forcesraw{6}*1e-12;

Freqs{5}=Freqsraw{8};
Amplitude_Sum{5}=Amplitude_Sumraw{8}*1e-9;
Work{5}=Workraw{8}*1e-21;
Forces{5}=Forcesraw{8}*1e-12;

axes(figs(1,1))
loglog(Freqs{1},Work{1}(:,end),'Color','b','LineWidth',linewidth+0.5)
hold on
loglog(Freqs{5},Work{5}(:,end),'Color','w','LineWidth',linewidth+0.5)
loglog(Freqs{2},Work{2}(:,end),'Color','k','LineWidth',linewidth+0.5)
% loglog(Freqs{3},Work{3}(:,end))
% loglog(Freqs{4},Work{4}(:,end))


yticks([1e-25 1e-24 1e-23 1e-22 1e-21 1e-20])
yticklabels({'10^{-25}' '10^{-24}' '10^{-23}' '10^{-22}' '10^{-21}' '10^{-20}'})
xticks([1 10 100 1000 10000 100000])
xticklabels({'10^{-3}' '10^{-2}' '10^{-1}' '10^0' '10^1' '10^2'})
xtickangle(0)
Landauerlimit=1.380649e-23*4.2*log(2); %factor 2 is to account for two processes
plot([1 1000000],[Landauerlimit Landauerlimit],'LineStyle','- -','color','c','LineWidth',linewidth+0.5)
text(figs(1,1), 5.4, 2.2  ,'k_BTln2','Units','centimeter','Color','c','FontSize',fontsize-1,'FontName',FontName);
xlim([1 1e5])
ylim([1e-24 1e-21])
colors=colororder;
text(figs(1,1), 1.5, 1.5  ,'\div4','Units','centimeter','Color','b','FontSize',fontsize-1,'FontName',FontName,'horizontalalignment','center');
text(figs(1,1), 5.2, 1.6  ,'   1 cycle','Units','centimeter','Color','b','FontSize',fontsize-1,'FontName',FontName);
text(figs(1,1), 5.2, 1  ,'1/4 cycle','Units','centimeter','Color','k','FontSize',fontsize-1,'FontName',FontName);
text(figs(1,1), 5.2, 1.3  ,'1/2 cycle','Units','centimeter','Color','w','FontSize',fontsize-1,'FontName',FontName);
% text(figs(2,1), X_size/2, Y_size+0.5  ,'double-well #3','Units','centimeter','Color','k','FontSize',fontsize,'FontName',FontName,'horizontalalignment','center');
% text(figs(1,1), 3.8, 0.4  ,'#4 1/4 cycle','Units','centimeter','Color',colors(5,:),'FontSize',fontsize-1,'FontName',FontName,'horizontalalignment','center');

axes(figs(2,1))
set(gca,'ZColor','none','YColor','none','XColor','none')

% set(gca,'XScale','linear','YScale','linear')
% dt=1e-5; 
% t4=1/4:dt:1/2;
% y4=-Forces{5}*1e15*cos(2*pi*t4);
% y4=[y4(1:end-1) y4(1:end-1) y4(1:end-1) y4];
% t4=1/4:dt:1.25;
% 
% dt=1e-5; 
% t2=1/4:dt:3/4;
% y2=-Forces{5}*1e15*cos(2*pi*t2);
% y2=[y2(1:end-1) y2];
% t2=1/4:dt:1.25;
% 
% dt=1e-5; 
% t1=1/4:dt:1.25;
% y1=-Forces{5}*1e15*cos(2*pi*t1);
% t1=1/4:dt:1.25;
% 
% plot(t1,y1)
% hold on
% plot(t2,y2)
% plot(t4,y4)
% xlim([0.25,1.25])
% ylim([-200,200])

%% loading batches function

function [Freqs,Amplitude_Sums,Forces,Works,rk_input,x,Upot]=batchloadsimulation(data)
    load(data)
    Freqs=Omega;
    Forces=F0;
    Works= WfF;
    Amplitude_Sums=dXfF;
    nu=nu;
    Eb=Eb;
    beta=beta;
    rk_input=nu*exp(-Eb*beta);
    U0=U0;
    x=x;
    x0=x0;
    xi=xi;
    Upot=-U0./(1+((x-x0)./xi).^2)-U0./(1+((x+x0)./xi).^2);
end

function [Freqs,Amplitude_Sums,Forces,Works]=OrganizeData(Freq,Amplitude_Sum,Force,Work,releventcurves)
    Amplitude_Sumt=[];
    Forcet=[];
    Workt=[];
    for i=releventcurves
        Forcet=[Forcet Force{i}];
        Workt=[Workt Work{i}];
        Amplitude_Sumt=[Amplitude_Sumt Amplitude_Sum{i}];
    end
    Freqs=Freq{releventcurves(1)};
    [Forces,b]=sort(Forcet);
    Amplitude_Sums=Amplitude_Sumt(:,b);
    Works=Workt(:,b);
end