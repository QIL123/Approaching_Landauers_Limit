%% Figure 1 presentation 

clear
close all

optionMid=2;
optionLow=1; %1 loads and plots 23.5-26.5 vortex, 2 plots 3.3-12.3 vortex. 2 has more frequency range from 07.3 and 3 is 20.5
wantedfreqLow=[100e3];
wantedfreqMid=[100e3];
wantedfreq_high=[100e3];

% set figure
len=6.5; %cm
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
Ynum=1; %axis in Y
% spaceX=(width-Xnum*X_size)/(Xnum+1);
% spaceY=(len-Ynum*Y_size)/(Ynum+1);
spaceX=1;
spaceY=0.1;
X_size=4.8;
factor=0.8;
Y_size=X_size*factor;
X0=0.7; %general offset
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
            'Units','centimeter',...
            'YAxisLocation','left',...
            'Position',posfig{i,j});
        box(figs(i,j),'on');    
        hold(figs(i,j),'all');
    end
end



%% Text
ylabelX_IP=text(figs(1,1),-1.1,posfig{1,1}(4)/2,'l_{\Omega} (nm)','Units','centimeter','Rotation',90,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

xlabelLow=text(figs(1,1),posfig{1,1}(3)/2,-1,'F_{\Omega} (fN)','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
xlabelmid=text(figs(1,2),posfig{1,2}(3)/2,-1,'F_{\Omega} (fN)','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
xlabelhigh=text(figs(1,3),posfig{1,3}(3)/2,-1,'F_{\Omega} (fN)','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

TitleLow=text(figs(1,1),posfig{1,1}(3)/2,posfig{1,1}(4)*1.17,'double-well #1','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
Titlemid=text(figs(1,2),posfig{1,2}(3)/2,posfig{1,2}(4)*1.17,'double-well #2','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
Titlehigh=text(figs(1,3),posfig{1,3}(3)/2,posfig{1,3}(4)*1.17,'double-well #3','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
%panel label
letterindex=0;
for j=[1]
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
    %load('C:\Users\Owner\Dropbox\QIL projects\Shaky shaky\data\May\23\AnalyzedBatch\Batch123plotData.mat')
    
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

%mid dissipation=
correctdir=strcat(directory(1:cutoff_i+12),'/Data/Vortex_2/AnalyzedBatch/Batch95plotData_including_Error_Est.mat');
load(correctdir)

FreqMid=freqCorrected;
[~,index_freq_mid]=min(abs(FreqMid(:,1)-wantedfreqMid));


ForceMid=FacCorrected(index_freq_mid,:);
WorkMid=WorkCorrected(index_freq_mid,:);
%Amplitude_SumMid=AmplitudeSumCorrected(index_freq_mid,:);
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

ft = fittype('a*x');


%high dissipation
axes(figs(1,1))
plot(ForceHigh(1,1:11)*1e15,Amplitude_SumHigh(1,1:11)*1e9,'.','MarkerSize',12,'color',colorcurves2)
hold on
fitHighLowerK=fit((ForceHigh(1,1:11))'*1e15,Amplitude_SumHigh(1,1:11)'*1e9,ft);
plot([ForceHigh(1,1:13)]*1e15,(fitHighLowerK([ForceHigh(1,1:13)*1e15])),'Color',colorlow,'LineWidth',1.5,'LineStyle','- -')
%KHighUpper=1/(fitHighUpperK.p1*1e15);
KHighLower=1/(fitHighLowerK.a);
% xlabelHighUpper=text(figs(1,1),0.1232,2.9081,"k_{eff} = "+round(KHighUpper*1e5)+" x 10^{-5} N/m",'Units','centimeter','Rotation',6,'Color',colorkeff,'FontSize',fontsize-1,'FontName',FontName)
xlabelhighLower=text(figs(1,1),1,3.45,"k = "+round(KHighLower*1e-1)+" x10^{-5}  N/m",'Units','centimeter','Rotation',0,'Color',colorlow,'FontSize',fontsize-2,'FontName',FontName)
% errorbar(ForceHigh(1,1:13)*1e15,Amplitude_SumHigh(1,1:13)*1e9,Uncertainty_High(1:13)*1e9)

xticks([220 230 240])
% xtickangle(0)
% ylim([6.5 6.8])
xlim([220 245])
ylim([6.2 7])
yticks([6.3 6.6 6.9])

%calculation of xi
Hc2=2.27; %[T]
Phi0=2.07e-15; %[Wb]
xi=(Phi0/(2*pi*Hc2))^0.5;
% 
% plot([220 350],[1 1]*xi*0.6,'linestyle','--','color',colorxi)
% text(figs(1,1),posfig{1,1}(3)*0.1,posfig{1,1}(4)*0.25,'0.6 \xi','units','centimeter','fontsize',fontsize,'FontName',FontName,'color',colorxi);

%Mid dissipation

axes(figs(1,2))

%Spring constant
% fitMidUpperK=fit((ForceMid(1,end-8:end-1)*1e15)',Amplitude_SumMid(1,end-8:end-1)','Poly1');
% plot([ForceMid(1,:)*1e15],(fitMidUpperK([ForceMid(1,:)*1e15])),'Color',colorkeff,'LineWidth',1.5,'LineStyle','- -')
fitMidLowerK=fit((ForceMid(1,1:8))'*1e15,Amplitude_SumMid(1,1:8)'*1e9,ft);
% KMidUpper=1/(fitMidUpperK.p1*1e15);
KMidLower=1/(fitMidLowerK.a);
% xlabelHighUpper=text(figs(1,2),1.1556,2.5377,"k_{eff} = "+round(KMidUpper*1e5)+" x 10^{-5} N/m",'Units','centimeter','Rotation',8,'Color',colorkeff,'FontSize',fontsize-1,'FontName',FontName);

plot(ForceMid(1,1:8)*1e15,Amplitude_SumMid(1,1:8)*1e9,'.','MarkerSize',12,'Color',colorcurves2)
hold on
plot([ForceMid(1,1:10)*1e15],(fitMidLowerK([ForceMid(1,1:10)*1e15])),'Color',colorlow,'LineWidth',1.5,'LineStyle','- -')
xlabelhighLower=text(figs(1,2),1,3.45,"k = "+round(KMidLower*1e-2)+" x10^{-4}  N/m",'Units','centimeter','Rotation',2,'Color',colorlow,'FontSize',fontsize-2,'FontName',FontName);

yticks([0.4 0.5 0.6])
xlim([65 100])
ylim([0.36 0.6])



%low Dissipation
axes(figs(1,3))

fitLowLowerK=fit((ForceLow(1,1:19))'*1e15,Amplitude_Sum_Low(1,1:19)'*1e9,ft);
% fitLowUpperK=fit((ForceLow(1,end-15:end)*1e15)',Amplitude_Sum_Low(1,end-15:end)','Poly1');
% KLowUpper=1/(fitLowUpperK.p1*1e15);
KLowLower=1/(fitLowLowerK.a);
% plot([0 ForceLow(1,:)*1e15 100],(fitLowUpperK([0 ForceLow(1,:)*1e15 100])),'Color',colorkeff,'LineWidth',1.5,'LineStyle','- -')

% %
% plot(ForceLowLowBias*1e15,InPhaseAmpLowLowBias,'.','MarkerSize',12,'Color',colorcurves)



% xlabelupper=text(figs(1,3),0.7117,0.9831,"k_{eff} = "+round(KLowUpper*1e5)+" x 10^{-5} N/m",'Units','centimeter','Rotation',1,'Color',colorkeff,'FontSize',fontsize-1,'FontName',FontName);
xlabelLow=text(figs(1,3),1,3.45,"k = "+round(KLowLower*1e-2)+" x10^{-4}  N/m",'Units','centimeter','Rotation',0,'Color',colorlow,'FontSize',fontsize-2,'FontName',FontName);


plot(ForceLow(1,1:19)*1e15,Amplitude_Sum_Low(1,1:19)*1e9,'.','MarkerSize',12,'Color',colorcurves2)
hold on
plot([ForceLow(1,1:25)*1e15],(fitLowLowerK([ForceLow(1,1:25)*1e15])),'Color',colorlow,'LineWidth',1.5,'LineStyle','- -')
% ylim([0 0.45])
% xlim([min(ForceLow(:))*1e15 75])


% 
% % k fit numbers
% % high dissipation
% ForceHighFit=ForceHigh(1,:);
% AmplitudeSumhighTwowell1=Amplitude_SumHigh(1,end-7:end-1);
% AmplitudeSumhighSinglewell1=Amplitude_SumHigh(2,1:7);
% TwoWell_1Fit=fit(ForceHighFit(end-7:end-1)',AmplitudeSumhighTwowell1','Poly1');
% singleWell_1Fit=fit(ForceHighFit(1:7)',AmplitudeSumhighSinglewell1','Poly1');
% kTwo_Well_1=1/TwoWell_1Fit.p1;
% kSingle_Well_1=1/singleWell_1Fit.p1;
% % Mid dissipation
% ForceMidFit=ForceMid(1,:);
% AmplitudeSumMidTwowell2=Amplitude_SumMid(1,end-10:end);
% AmplitudeSumMidSinglewell2=Amplitude_SumMid(2,1:8);
% TwoWell_2Fit=fit(ForceMidFit(end-10:end)',AmplitudeSumMidTwowell2','Poly1');
% singleWell_2Fit=fit(ForceMidFit(1:8)',AmplitudeSumMidSinglewell2','Poly1');
% kTwo_Well_2=1/TwoWell_2Fit.p1;
% kSingle_Well_2=1/singleWell_2Fit.p1;
% % Low dissipation
% ForceLowFit=ForceLow(1,:);
% AmplitudeSumLowTwowell3=Amplitude_Sum_Low(1,end-8:end);
% AmplitudeSumLowSinglewell3=Amplitude_Sum_Low(2,1:10);
% TwoWell_3Fit=fit(ForceLowFit(end-8:end)',AmplitudeSumLowTwowell3','Poly1');
% singleWell_3Fit=fit(ForceLowFit(1:10)',AmplitudeSumLowSinglewell3','Poly1');
% kTwo_Well_3=1/TwoWell_3Fit.p1;
% kSingle_Well_3=1/singleWell_3Fit.p1;
