%% Figure 1 presentation 

clear
close all

optionMid=2;
optionLow=1; %1 loads and plots 23.5-26.5 vortex, 2 plots 3.3-12.3 vortex. 2 has more frequency range from 07.3 and 3 is 20.5
wantedfreqLow=[0.3e3 100e3];
wantedfreqMid=[0.3e3 100e3];
wantedfreq_high=[0.3e3 100e3];

% set figure
len=10; %cm
width=18.3; %cm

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
Xnum=3; %axis in X
Ynum=2; %axis in Y
% spaceX=(width-Xnum*X_size)/(Xnum+1);
% spaceY=(len-Ynum*Y_size)/(Ynum+1);
spaceX=0.8;
spaceY=0.1;
X_size=4.8;
factor=0.8;
Y_size=X_size*factor;
X0=1; %general offset
Y0=1.3;%general offset

colorcurves1=[12 74 112]/255;
%colorcurves1=[36 109 156]/255;
colorcurves2=[30 100 255]/255;
% colorxi=[1 0 0];
% colorkeff=[108 185 125]/255;
%colorkeff=[108 185 125]/255;
colorhigh=[0 100 0]/255;
colormid=[0 175 0]/255;
colorlow=[0 255 0]/255;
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
ylabelWork=text(figs(2,1),-1.1,posfig{1,1}(4)/2,'Work (10^{-21}J)','Units','centimeter','Rotation',90,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
ylabelX_IP=text(figs(1,1),-1.1,posfig{1,1}(4)/2,'l_{\Omega} (nm)','Units','centimeter','Rotation',90,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

xlabelLow=text(figs(1,1),posfig{1,1}(3)/2,-1,'F_{\Omega} (fN)','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
xlabelmid=text(figs(1,2),posfig{1,2}(3)/2,-1,'F_{\Omega} (fN)','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
xlabelhigh=text(figs(1,3),posfig{1,3}(3)/2,-1,'F_{\Omega} (fN)','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

TitleLow=text(figs(2,1),posfig{2,1}(3)/2,posfig{2,1}(4)*1.17,'double-well #1','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
Titlemid=text(figs(2,2),posfig{2,2}(3)/2,posfig{2,2}(4)*1.17,'double-well #2','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
Titlehigh=text(figs(2,3),posfig{2,3}(3)/2,posfig{2,3}(4)*1.17,'double-well #3','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
%panel label
letterindex=0;
for j=[2 1]
    for i=1:3
    letterindex=letterindex+1;
    text(figs(j,i),posfig{1,1}(3)*0.05,posfig{1,1}(4)*0.9,char(96+letterindex),'Units','centimeter','Rotation',2,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName)
    end
end

%% data loading

%low dissipation
    directory=cd;
    cutoff_i=regexp(directory,'codes and dat');
    correctdir=strcat(directory(1:cutoff_i+12),'/Data/Vortex_3/AnalyzedBatch/Batch123plotData_including_Error_Est.mat');
    load(correctdir)
    
    Amplitude_SumLowExcitation=AmplitudeSumCorrected;
    ForceLowExcitation=FacCorrected(1,:);
    WorkLowExcitation=WorkCorrected;
    InPhaseAmpLowExcitation=Amplitude_In_PhaseCorrected;
    frequencies_1=freqCorrected;

    correctdir2=strcat(directory(1:cutoff_i+12),'/Data/Vortex_3/AnalyzedBatch/Batch124plotData_including_Error_Est.mat');
    load(correctdir2)
    ForcemidExcitation=FacCorrected;
    WorkmidExcitation=WorkCorrected;
    InPhaseAmpmidExcitation=Amplitude_In_PhaseCorrected;
    frequencies_2=freqCorrected;
    Amplitude_SummidExcitation=AmplitudeSumCorrected;

    correctdir3=strcat(directory(1:cutoff_i+12),'/Data/Vortex_3/AnalyzedBatch/Batch125plotData_including_Error_Est.mat');
    load(correctdir3)
    ForcehighExcitation=FacCorrected;
    WorkhighExcitation=WorkCorrected;
    InPhaseAmphighExcitation=Amplitude_In_PhaseCorrected;
    frequencies_3=freqCorrected;
    Amplitude_SumhighExcitation=AmplitudeSumCorrected;
    
    
    frequencies=[frequencies_1 frequencies_2 frequencies_3];
    [Force,b]=sort([ForceLowExcitation(1,:) ForcemidExcitation(1,:) ForcehighExcitation(1,:)]);
    InPhaseAmplitude=[InPhaseAmpLowExcitation InPhaseAmpmidExcitation InPhaseAmphighExcitation];
    Amplitude_Sum=[Amplitude_SumLowExcitation Amplitude_SummidExcitation Amplitude_SumhighExcitation];
    
    InPhaseAmplitudesorted=InPhaseAmplitude(:,b);
    Amplitude_Sumsorted=Amplitude_Sum(:,b);
    Work=[WorkLowExcitation WorkmidExcitation WorkhighExcitation];
    Worksorted=Work(:,b);

    [~,index_freq_Low]=min(abs(frequencies(:,1)-wantedfreqLow));
    Amplitude_Sum_Low=Amplitude_Sumsorted(index_freq_Low,:)
    Work_Low=Worksorted(index_freq_Low,:);
    ForceLow=Force;
    InPhaseAmplitudeLow=InPhaseAmplitudesorted(index_freq_Low,:);

%mid dissipation
directory=cd;
correctdir=strcat(directory(1:cutoff_i+12),'/Data/Vortex_2/AnalyzedBatch/Batch95plotData_including_Error_Est.mat');
load(correctdir)

FreqMid=freqCorrected;
[~,index_freq_mid]=min(abs(FreqMid(:,1)-wantedfreqMid));


ForceMid=FacCorrected(index_freq_mid,:);
WorkMid=WorkCorrected(index_freq_mid,:);
InPhaseAmpMid=Amplitude_In_PhaseCorrected(index_freq_mid,:);
OutofPhaseAmpMid=Amplitude_Out_of_PhaseCorrected(index_freq_mid,:);
Amplitude_SumMid=sqrt(OutofPhaseAmpMid.^2+InPhaseAmpMid.^2);

%high dissipation

correctdir=strcat(directory(1:cutoff_i+12),'/Data/Vortex_1/AnalyzedBatch/Batch102plotData_including_Error_Est.mat');
load(correctdir)
FreqHigh=freqCorrected;
[~,index_freq_high]=min(abs(FreqMid(:,1)-wantedfreq_high));
ForceHigh=FacCorrected(index_freq_high,:);
WorkHigh=WorkCorrected(index_freq_high,:);
Amplitude_SumHigh=AmplitudeSumCorrected(index_freq_high,:);
InPhaseAmpHigh=Amplitude_In_PhaseCorrected(index_freq_high,:);

%% ploting

%high dissipation
axes(figs(2,1))
plot(ForceHigh(1,:)*1e15,WorkHigh(1,:),'.','MarkerSize',12,'color',colorcurves1)
hold on
plot(ForceHigh(2,:)*1e15,WorkHigh(2,:),'.','MarkerSize',12,'color',colorcurves2)
relevantFreqHigh=FreqHigh(index_freq_high,1);
plot([241 241],[0 1.25]*1e-20,'linestyle','--','color',colorcurves1);
text(figs(2,1),posfig{2,1}(3)*0.17,posfig{2,1}(4)*0.25,'F_c','Units','centimeter','fontsize',fontsize,'FontName',FontName,'color',colorcurves1);
plot([263 263],[0 1.25]*1e-20,'linestyle','--','color',colorcurves2);
text(figs(2,1),posfig{2,1}(3)*0.55,posfig{2,1}(4)*0.25,'F_c','Units','centimeter','fontsize',fontsize,'FontName',FontName,'color',colorcurves2);
text(figs(2,1),posfig{2,1}(3)*0.05,posfig{2,1}(4)*0.75,strcat((num2str(round(relevantFreqHigh(1)*1e-3,1))),' kHz'),'Units','centimeter','fontsize',fontsize,'FontName',FontName,'Color',colorcurves1);
text(figs(2,1),posfig{2,1}(3)*0.05,posfig{2,1}(4)*0.65,strcat(num2str(round(relevantFreqHigh(2)*1e-3)),' kHz'),'Units','centimeter','fontsize',fontsize,'FontName',FontName,'Color',colorcurves2);
yticks([0 1e-20 2e-20 3e-20])
yticklabels({'0' '10' '20' '30'})


%ylim([-1e-21 max(WorkHigh)+max(WorkHigh)/20])
xlim([219 300])
ylim([0 max(WorkHigh(:))+0.05*max(WorkHigh(:))])

axes(figs(1,1))
plot(ForceHigh(1,:)*1e15,Amplitude_SumHigh(1,:),'.','MarkerSize',12,'color',colorcurves1)
hold on
plot(ForceHigh(2,:)*1e15,Amplitude_SumHigh(2,:),'.','MarkerSize',12,'color',colorcurves2)
% errorbar(ForceHigh(1,:)*1e15,Amplitude_SumHigh(1,:),Uncertainty_High(1,:),'LineStyle','none','Color',colorcurves1)
% errorbar(ForceHigh(2,:)*1e15,Amplitude_SumHigh(2,:),Uncertainty_High(2,:),'LineStyle','none','Color',colorcurves2)
% 

yticks([0 0.25e-7 0.5e-7])
yticklabels({'0' '25' '50'})
%fitHighUpperK=fit((ForceHigh(1,end-7:end-2))',Amplitude_SumHigh(1,end-7:end-2)','Poly1');
%plot([ForceHigh(1,:)*1e15],(fitHighUpperK([ForceHigh(1,:)*1e15])),'Color',colorkeff,'LineWidth',1.5,'LineStyle','- -')
fitHighLowerK=fit((ForceHigh(2,1:10))',Amplitude_SumHigh(2,1:10)','Poly1');
% plot([ForceHigh(2,:)*1e15],(fitHighLowerK([ForceHigh(2,:)])),'Color',colorlow,'LineWidth',1.5,'LineStyle','- -')
%KHighUpper=1/(fitHighUpperK.p1*1e15);
KHighLower=1/(fitHighLowerK.p1);
% xlabelHighUpper=text(figs(1,1),0.1232,2.9081,"k_{eff} = "+round(KHighUpper*1e5)+" x 10^{-5} N/m",'Units','centimeter','Rotation',6,'Color',colorkeff,'FontSize',fontsize-1,'FontName',FontName)
% xlabelhighLower=text(figs(1,3),2.1645,3.45,"k = "+round(KHighLower*1e4)+" x 10^{-4} N/m",'Units','centimeter','Rotation',0,'Color',colorhigh,'FontSize',fontsize-2,'FontName',FontName)
ylim([0 max(Amplitude_SumHigh(:))+max(Amplitude_SumHigh(:))/20])
xticks([220 260 300])
xticklabels({'220' '260' '300'})
xlim([219 300])

% ylim([6.5 6.8])
% xlim([220 260])
%calculation of xi
Hc2=2.27; %[T]
Phi0=2.07e-15; %[Wb]
xi=(Phi0/(2*pi*Hc2))^0.5;
% 
% plot([220 350],[1 1]*xi*0.6,'linestyle','--','color',colorxi)
% text(figs(1,1),posfig{1,1}(3)*0.1,posfig{1,1}(4)*0.25,'0.6 \xi','units','centimeter','fontsize',fontsize,'FontName',FontName,'color',colorxi);

%Mid dissipation
axes(figs(2,2))
plot(ForceMid(1,:)*1e15,WorkMid(1,:),'.','MarkerSize',12,'color',colorcurves1)
hold on
plot(ForceMid(2,:)*1e15,WorkMid(2,:),'.','MarkerSize',12,'color',colorcurves2)

% plot([151 151],[0.2 1.2]*1e-20,'linestyle','--','color',colorcurves1);
% text(figs(2,2),posfig{2,3}(3)*0.25,posfig{2,1}(4)*0.4,'F_c','Units','centimeter','fontsize',fontsize,'FontName',FontName,'color',colorcurves1);
% plot([213.5 213.5],[0.4 1.4]*1e-20,'linestyle','--','color',colorcurves2);
% text(figs(2,2),posfig{2,3}(3)*0.7,posfig{2,1}(4)*0.45,'F_c','Units','centimeter','fontsize',fontsize,'FontName',FontName,'color',colorcurves2);

%ylim([-1e-21 max(WorkHigh)+max(WorkHigh)/20])
%factorlabelLow=text(figs(2,2),0.2,2.2,['X2'],'Units','centimeter','Color','k','FontSize',18,'FontName',FontName)
xlim([min(ForceMid(:)*1e15) max(ForceMid(:))*1e15])
ylim([0 max(WorkMid(:))+0.05*max(WorkMid(:))])
yticks([0 0.2e-20 0.4e-20 0.6e-20 0.8e-20 1e-20])
yticklabels({'0' '2' '4' '6' '8' '10'})

axes(figs(1,2))
plot(ForceMid(1,:)*1e15,Amplitude_SumMid(1,:),'.','MarkerSize',12,'color',colorcurves1)
hold on
plot(ForceMid(2,:)*1e15,Amplitude_SumMid(2,:),'.','MarkerSize',12,'color',colorcurves2)
% errorbar(ForceMid(1,:)*1e15,Amplitude_SumMid(1,:),Uncertainty_Mid(1,:),'LineStyle','none','Color',colorcurves1)
% errorbar(ForceMid(2,:)*1e15,Amplitude_SumMid(2,:),Uncertainty_Mid(2,:),'LineStyle','none','Color',colorcurves2)
% 

yticks([0 0.25e-7 0.5e-7])
yticklabels({'0' '25' '50'})


%Spring constant
% fitMidUpperK=fit((ForceMid(1,end-8:end-1)*1e15)',Amplitude_SumMid(1,end-8:end-1)','Poly1');
% plot([ForceMid(1,:)*1e15],(fitMidUpperK([ForceMid(1,:)*1e15])),'Color',colorkeff,'LineWidth',1.5,'LineStyle','- -')
fitMidLowerK=fit((ForceMid(2,1:8))',Amplitude_SumMid(2,1:8)','Poly1');
% plot([ForceMid(2,:)*1e15],(fitMidLowerK([ForceMid(2,:)])),'Color',colorlow,'LineWidth',1.5,'LineStyle','- -')
% KMidUpper=1/(fitMidUpperK.p1*1e15);
KMidLower=1/(fitMidLowerK.p1);
% xlabelHighUpper=text(figs(1,2),1.1556,2.5377,"k_{eff} = "+round(KMidUpper*1e5)+" x 10^{-5} N/m",'Units','centimeter','Rotation',8,'Color',colorkeff,'FontSize',fontsize-1,'FontName',FontName);
% xlabelhighLower=text(figs(1,3),2.1645,3.1,"k = "+round(KMidLower*1e4)+" x 10^{-4} N/m",'Units','centimeter','Rotation',2,'Color',colormid,'FontSize',fontsize-2,'FontName',FontName);

ylim([0 max(Amplitude_SumHigh(:))+max(Amplitude_SumHigh(:))/20])
xticks([70 125 180])
xticklabels({'70' '125' '180'})
xlim([min(ForceMid(:)*1e15) max(ForceMid(:))*1e15])



%low Dissipation
axes(figs(2,3))
plot(ForceLow(1,:)*1e15,abs(Work_Low(1,:)),'.','MarkerSize',12,'Color',colorcurves1)
hold on
plot(ForceLow(1,:)*1e15,abs(Work_Low(2,:)),'.','MarkerSize',12,'Color',colorcurves2)
yticks([0 0.5e-21 0.1e-20 0.15e-20])
yticklabels({'0' '0.5' '1' '1.5'})
%ylim([-1e-21 max(WorkHigh)+max(WorkHigh)])
% plot(ForceLowLowBias*1e15,WorkLowLowBias,'.','MarkerSize',12,'Color',colorcurves)
ylim([0 max(abs(Work_Low(:)))+0.05*max(abs(Work_Low(:)))])
xlim([min(ForceLow(:))*1e15 max(ForceLow(:))*1e15])

% plot([46 46],[0.02 0.3]*1e-21,'linestyle','--','color',colorcurves1);
% text(figs(2,3),posfig{2,3}(3)*0.27,posfig{2,1}(4)*0.25,'F_c','Units','centimeter','fontsize',fontsize,'FontName',FontName,'color',colorcurves1);
% plot([124 124],[0.2 0.6]*1e-21,'linestyle','--','color',colorcurves2);
% text(figs(2,3),posfig{2,3}(3)*0.78,posfig{2,1}(4)*0.37,'F_c','Units','centimeter','fontsize',fontsize,'FontName',FontName,'color',colorcurves2);


Landauerlimit=4*1.380649e-23*4.2*log(2); %factor 2 is to account for two processes

plot([0 1000],[Landauerlimit Landauerlimit],'LineStyle','- -','color',[0.76,0.36,0.85],'LineWidth',1)
text(figs(2,3), 1.2519, 0.8523  ,'4k_BTln2','Units','centimeter','Color',[0.76,0.36,0.85],'FontSize',fontsize-1,'FontName',FontName,'horizontalalignment','center');
% text(figs(2,3),3.3015,0.3385,'Landauer''s limit','Units','centimeter','Color',[1 0 0],'FontSize',fontsize-1,'FontName',FontName,'horizontalalignment','center');

%yticks([0 0.1e-19 0.2e-19])
%yticklabels({'0' '10' '20'})

%factorlabelLow=text(figs(2,1),0.2,2.2,['X20'],'Units','centimeter','Color','k','FontSize',18,'FontName',FontName)

axes(figs(1,3))
plot(ForceLow(1,:)*1e15,Amplitude_Sum_Low(1,:),'.','MarkerSize',12,'Color',colorcurves1)
hold on
plot(ForceLow(1,:)*1e15,Amplitude_Sum_Low(2,:),'.','MarkerSize',12,'Color',colorcurves2)

xlim([min(ForceLow(:))*1e15 max(ForceLow(:))*1e15])
xticks([10 90 170])
xticklabels({'10' '90' '170'})
yticks([0 0.25e-7 0.5e-7])
yticklabels({'0' '25' '50'})
fitLowLowerK=fit((ForceLow(1,1:19))',Amplitude_Sum_Low(2,1:19)','Poly1');
% fitLowUpperK=fit((ForceLow(1,end-15:end)*1e15)',Amplitude_Sum_Low(1,end-15:end)','Poly1');
% KLowUpper=1/(fitLowUpperK.p1*1e15);
KLowLower=1/(fitLowLowerK.p1);
% plot([ForceLow(1,:)*1e15],(fitLowLowerK([ForceLow(1,:)])),'Color',colorlow,'LineWidth',1.5,'LineStyle','- -')
% plot([0 ForceLow(1,:)*1e15 100],(fitLowUpperK([0 ForceLow(1,:)*1e15 100])),'Color',colorkeff,'LineWidth',1.5,'LineStyle','- -')

% %
% plot(ForceLowLowBias*1e15,InPhaseAmpLowLowBias,'.','MarkerSize',12,'Color',colorcurves)



% xlabelupper=text(figs(1,3),0.7117,0.9831,"k_{eff} = "+round(KLowUpper*1e5)+" x 10^{-5} N/m",'Units','centimeter','Rotation',1,'Color',colorkeff,'FontSize',fontsize-1,'FontName',FontName);
% xlabelLow=text(figs(1,3),2.1645,2.8,"k = "+round(KLowLower*1e5)+" x 10^{-5} N/m",'Units','centimeter','Rotation',0,'Color',colorlow,'FontSize',fontsize-2,'FontName',FontName);

ylim([0 max(Amplitude_SumHigh(:))+max(Amplitude_SumHigh(:))/20])

% errorbar(ForceLow(1,:)*1e15,Amplitude_Sum_Low(1,:),Uncertainty_Low(1,:),'LineStyle','none','Color',colorcurves1)
% errorbar(ForceLow(2,:)*1e15,Amplitude_Sum_Low(2,:),Uncertainty_Low(2,:),'LineStyle','none','Color',colorcurves2)
% ylim([0 0.45])
% xlim([min(ForceLow(:))*1e15 75])



% k fit numbers
% high dissipation
ForceHighFit=ForceHigh(1,:);
AmplitudeSumhighTwowell1=Amplitude_SumHigh(1,end-7:end-1);
AmplitudeSumhighSinglewell1=Amplitude_SumHigh(2,1:7);
TwoWell_1Fit=fit(ForceHighFit(end-7:end-1)',AmplitudeSumhighTwowell1','Poly1');
singleWell_1Fit=fit(ForceHighFit(1:7)',AmplitudeSumhighSinglewell1','Poly1');
kTwo_Well_1=1/TwoWell_1Fit.p1;
kSingle_Well_1=1/singleWell_1Fit.p1;
% Mid dissipation
ForceMidFit=ForceMid(1,:);
AmplitudeSumMidTwowell2=Amplitude_SumMid(1,end-10:end);
AmplitudeSumMidSinglewell2=Amplitude_SumMid(2,1:8);
TwoWell_2Fit=fit(ForceMidFit(end-10:end)',AmplitudeSumMidTwowell2','Poly1');
singleWell_2Fit=fit(ForceMidFit(1:8)',AmplitudeSumMidSinglewell2','Poly1');
kTwo_Well_2=1/TwoWell_2Fit.p1;
kSingle_Well_2=1/singleWell_2Fit.p1;
% Low dissipation
ForceLowFit=ForceLow(1,:);
AmplitudeSumLowTwowell3=Amplitude_Sum_Low(1,end-8:end);
AmplitudeSumLowSinglewell3=Amplitude_Sum_Low(2,1:10);
TwoWell_3Fit=fit(ForceLowFit(end-8:end)',AmplitudeSumLowTwowell3','Poly1');
singleWell_3Fit=fit(ForceLowFit(1:10)',AmplitudeSumLowSinglewell3','Poly1');
kTwo_Well_3=1/TwoWell_3Fit.p1;
kSingle_Well_3=1/singleWell_3Fit.p1;
