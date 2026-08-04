 %% Low dissipation vortex collection 

clear
close all
numberoffitparameters=1;
wantedfreqLow=150e3; %cutoff frequency for low disssipation vortex
fitcurvecolor='k'; %[27 120 55]/256
% set figure
len=10.1*2; %cm
width=18.3; %cm

newfig=figure('NumberTitle', 'off', 'Name', 'Fit');
Position=[0.5 1.5 width len];
clf
set(newfig,'Units','centimeters')
set(newfig,'Position',Position,'Color',[1 1 1])
fontcolor='k';
linewidth=1;
linewidth_curve=1.5;
fontsize=12;
FontName='Arial';


% plot a
Xnum=3; %axis in X
Ynum=4; %axis in Y
% spaceX=(width-Xnum*X_size)/(Xnum+1);
% spaceY=(len-Ynum*Y_size)/(Ynum+1);
spaceX=0;
spaceY=0;
X_size=width/Xnum-spaceX-0.7;
factor=0.7;
Y_size=X_size*factor;
X0=1.75; %general offset
Y0=1.5;%general offset
SpaceYLines=2.5;
% posfig=[spaceX spaceY X_size  Y_size];
for i=3:Ynum
    for j=1:Xnum
        x0=X0+spaceX*j+X_size*(j-1);
        y0=Y0+spaceY*i+Y_size*(i-1)+SpaceYLines;
        posfig(i,j)={[x0 y0 X_size Y_size]};
        figs(i,j)=axes('Parent',newfig,...
            'ZColor',fontcolor,'YColor',fontcolor,'XColor',fontcolor,...
            'LineWidth',linewidth,...
            'FontSize',fontsize,...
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

for i=1:2
    for j=1:Xnum
        x0=X0+spaceX*j+X_size*(j-1);
        y0=Y0+spaceY*i+Y_size*(i-1);
        posfig(i,j)={[x0 y0 X_size Y_size]};
        figs(i,j)=axes('Parent',newfig,...
            'ZColor',fontcolor,'YColor',fontcolor,'XColor',fontcolor,...
            'LineWidth',linewidth,...
            'FontSize',fontsize,...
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

ysizecolormap=Y_size*0.03;
yPOScolormap=2*Y_size+Y0+0.05;

posfig(1,4)={[X_size+spaceX+X0-X_size*0.3 yPOScolormap X_size*0.3 ysizecolormap]};
figs(1,4)=axes('Parent',newfig,...
    'ZColor',fontcolor,'XColor','none','YColor','none',...
    'LineWidth',linewidth,...
    'FontSize',fontsize,...
    'FontName',FontName,...
    'Units','centimeters',...
    'Position',posfig{1,4});
box(figs(1,4),'on');    
hold(figs(1,4),'all');

posfig(1,5)={[2*X_size+X0-X_size*0.3 yPOScolormap X_size*0.3 ysizecolormap]};
figs(1,5)=axes('Parent',newfig,...
    'ZColor',fontcolor,'XColor','none','YColor','none',...
    'LineWidth',linewidth,...
    'FontSize',fontsize,...
    'FontName',FontName,...
    'Units','centimeters',...
    'Position',posfig{1,5});
box(figs(1,5),'on');    
hold(figs(1,5),'all');

posfig(1,6)={[3*X_size+X0-X_size*0.3 yPOScolormap X_size*0.3 ysizecolormap]};
figs(1,6)=axes('Parent',newfig,...
    'ZColor',fontcolor,'XColor','none','YColor','none',...
    'LineWidth',linewidth,...
    'FontSize',fontsize,...
    'FontName',FontName,...
    'Units','centimeters',...
    'Position',posfig{1,6});
box(figs(1,6),'on');    
hold(figs(1,6),'all');


posfig(2,4)={[X_size+spaceX+X0-X_size*0.3 yPOScolormap*2+SpaceYLines-Y0-0.07 X_size*0.3 ysizecolormap*1.2]};
figs(2,4)=axes('Parent',newfig,...
    'ZColor',fontcolor,'XColor','none','YColor','none',...
    'LineWidth',linewidth,...
    'FontSize',fontsize,...
    'FontName',FontName,...
    'Units','centimeters',...
    'Position',posfig{2,4});
box(figs(2,4),'on');    
hold(figs(2,4),'all');

posfig(2,5)={[2*X_size+X0-X_size*0.3 yPOScolormap*2+SpaceYLines-Y0-0.07 X_size*0.3 ysizecolormap*1.2]};
figs(2,5)=axes('Parent',newfig,...
    'ZColor',fontcolor,'XColor','none','YColor','none',...
    'LineWidth',linewidth,...
    'FontSize',fontsize,...
    'FontName',FontName,...
    'Units','centimeters',...
    'Position',posfig{2,5});
box(figs(2,5),'on');    
hold(figs(2,5),'all');

posfig(2,6)={[3*X_size+3*spaceX+X0-X_size*0.3 yPOScolormap*2+SpaceYLines-Y0-0.07 X_size*0.3 ysizecolormap*1.2]};
figs(2,6)=axes('Parent',newfig,...
    'ZColor',fontcolor,'XColor','none','YColor','none',...
    'LineWidth',linewidth,...
    'FontSize',fontsize,...
    'FontName',FontName,...
    'Units','centimeters',...
    'Position',posfig{2,6});
box(figs(2,6),'on');    
hold(figs(2,6),'all');


%% Text
ylabelWork=text(figs(2,1),-1.4,Y_size/2,'Work (J)','Units','centimeters','Rotation',90,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')
ylabelX_IP=text(figs(1,1),-1.4,Y_size/2,'{l_{\Omega}} (m)','Units','centimeters','Rotation',90,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')
ylabelWork=text(figs(4,1),-1.4,Y_size/2,'Work (J)','Units','centimeters','Rotation',90,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')
ylabelX_IP=text(figs(3,1),-1.4,Y_size/2,'{l_{\Omega}} (m)','Units','centimeters','Rotation',90,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')

xlabel4=text(figs(1,1),X_size/2,-1,'\Omega/2\pi (kHz)','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
xlabel6=text(figs(1,3),X_size/2,-1,'\Omega/2\pi (kHz)','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
xlabel5=text(figs(1,2),X_size/2,-1,'\Omega/2\pi (kHz)','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
xlabel1=text(figs(3,1),X_size/2,-1,'\Omega/2\pi (kHz)','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
xlabel2=text(figs(3,2),X_size/2,-1,'\Omega/2\pi (kHz)','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
xlabel3=text(figs(3,3),X_size/2,-1,'\Omega/2\pi (kHz)','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

TitleLow=text(figs(4,1),X_size/2,Y_size+0.8,'double-well #5','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
Titlemid=text(figs(4,2),X_size/2,Y_size+0.8,'double-well #6','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
Titlehigh=text(figs(4,3),X_size/2,Y_size+0.8,'double-well #7','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

TitleLow=text(figs(2,1),X_size/2,Y_size+0.8,'double-well #8','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
Titlemid=text(figs(2,2),X_size/2,Y_size+0.8,'double-well #9','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
Titlemid=text(figs(2,3),X_size/2,Y_size+0.8,'double-well #10','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

letterindex=0;
for j=[3 1 4 2]
    if j==3 || j==4
        endi=3;
    else
        endi=3;
    end
    for i=1:endi
        letterindex=letterindex+1;
        text(figs(j,i),posfig{1,1}(3)*0.03,posfig{1,1}(4)*0.07,char(96+letterindex),'Units','centimeter','Rotation',2,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName)
    end
end
%% Loading Data
% vortex 1 our guy 23.5

directory=cd;
cutoff_i=regexp(directory,'codes and dat');
runfolder=directory(1:cutoff_i+12);
cd(runfolder)

    load(runfolder+"/Codes/ErrorEst/ErrorEstimation.mat")
    folder = runfolder+"/Codes/PlotCodes/Figure S5  Measured displacement amplitudes and work as functions of the"; 
    addpath(genpath(folder))
    addpath(runfolder+"/Codes/PlotCodes")
    correctdir={};
    Freqs={};
    Amplitude_Sum={};
    Forces={};
    Work={};
    % Well #3:
    correctdir{1}=strcat(runfolder,'/Data/Vortex_3/AnalyzedBatch/Batch123plotData_including_Error_Est.mat');
    correctdir{2}=strcat(runfolder,'/Data/Vortex_3/AnalyzedBatch/Batch124plotData_including_Error_Est.mat');
    correctdir{3}=strcat(runfolder,'/Data/Vortex_3/AnalyzedBatch/Batch125plotData_including_Error_Est.mat');
    [Freqs{1},Amplitude_Sum{1},Forces{1},Work{1}]=batchload(correctdir,wantedfreqLow,MinDeltaX);
    
    % Well #4:
    correctdir={};
    correctdir{1}=strcat(runfolder,'/Data/Vortex_4/AnalyzedBatch/Batch122plotData_including_Error_Est.mat');
    [Freqs{2},Amplitude_Sum{2},Forces{2},Work{2}]=batchload(correctdir,wantedfreqLow,MinDeltaX);

    % Well #5:
    correctdir={};
    correctdir{1}=strcat(runfolder,'/Data/Vortex_5/AnalyzedBatch/Batch82plotData_including_Error_Est.mat');
    [Freqs{3},Amplitude_Sum{3},Forces{3},Work{3}]=batchload(correctdir,wantedfreqLow,MinDeltaX);

    % Well #6:
    correctdir{1}=strcat(runfolder,'/Data/Vortex_6/AnalyzedBatch/Batch100plotData_including_Error_Est.mat');
    correctdir{2}=strcat(runfolder,'/Data/Vortex_6/AnalyzedBatch/Batch101plotData_including_Error_Est.mat');
    [Freqs{4},Amplitude_Sum{4},Forces{4},Work{4}]=batchload(correctdir,wantedfreqLow,MinDeltaX);

    % Well #8:
    correctdir={};
    correctdir{1}=strcat(runfolder,'/Data/Vortex_8/AnalyzedBatch/Batch103plotData_including_Error_Est.mat');
    correctdir{2}=strcat(runfolder,'/Data/Vortex_8/AnalyzedBatch/Batch105plotData_including_Error_Est.mat');
    [Freqs{5},Amplitude_Sum{5},Forces{5},Work{5}]=batchload(correctdir,wantedfreqLow,MinDeltaX);

    % Well #9:
    correctdir={};
    correctdir{1}=strcat(runfolder,'/Data/Vortex_9/AnalyzedBatch/Batch121plotData_including_Error_Est.mat');
    [Freqs{6},Amplitude_Sum{6},Forces{6},Work{6}]=batchload(correctdir,wantedfreqLow,MinDeltaX);

    % Well #10:
    correctdir={};
    correctdir{1}=strcat(runfolder,'/Data/Vortex_10/AnalyzedBatch/Batch120plotData_including_Error_Est.mat');
    [Freqs{7},Amplitude_Sum{7},Forces{7},Work{7}]=batchload(correctdir,wantedfreqLow,MinDeltaX);

    % Well #7:
    correctdir={};
    correctdir{1}=strcat(runfolder,'/Data/Vortex_7/AnalyzedBatch/Batch88plotData_including_Error_Est.mat');
    correctdir{2}=strcat(runfolder,'/Data/Vortex_7/AnalyzedBatch/Batch87plotData_including_Error_Est.mat');
    correctdir{3}=strcat(runfolder,'/Data/Vortex_7/AnalyzedBatch/Batch90plotData_including_Error_Est.mat');
    [Freqs{8},Amplitude_Sum{8},Forces{8},Work{8}]=batchload(correctdir,wantedfreqLow,MinDeltaX);
     Amplitude_Sum{8}=Amplitude_Sum{8}(:,2:end-7);
     Work{8}=Work{8}(:,2:end-7);
     Forces{8}=Forces{8}(2:end-7);

r_k_fit=[4900 3057 1066 5859.6 16156.5 89972.3 612380 7988.2];
r_k_lower_bound=[800 300 100 1000 4000 12000 100000 2000];
r_k_upper_bound=[1100 400 100 1300 6000 13000 100000 3000];


l_0_fit=[0 6.61 7.21 5.81 5.9 5.6 6.91 5.94]*1e-9;
l_0_lower_bound=[0 0.1 0.14 0.23 0.34 0.1 0.14 0.36]*1e-9;
l_0_upper_bound=[0 0.1 0.29 0.11 0.24 0.1 0.3 0.36]*1e-9;
curve_number=[13 3 1 1 2 2 6 3];
Temp=4.2;
kb=1.38e-23;
kbT=kb*Temp;
%% plotting
fignum=[1:3 1:3];
curvenum=[5:7 3 4 8];
k=[1,1,1,2,2,2];
sigdig=[0 -1 -2 1 0 0];
markersize=8;
for j=1:6
    [colors1]=PlotColorGenInterpolation(Forces{curvenum(j)},1);
    [colors]=PlotColorGen(length(Forces{curvenum(j)}),1);
    
    axes(figs(k(j)*2,fignum(j)))
    for i=1:length(Forces{curvenum(j)})
        loglog(Freqs{curvenum(j)},abs(Work{curvenum(j)}(:,i)),'Color',colors1(i,:),'Marker','.','MarkerSize',markersize)
        hold on
    end
    for r=1:curve_number(curvenum(j))
        theoretical=calculate_theoretical_curve(Freqs{curvenum(j)}, r_k_fit(curvenum(j))/(2*pi), l_0_fit(curvenum(j)), Forces{curvenum(j)}(r), kbT, 'work');
        loglog(Freqs{j},theoretical,'--','color','m','linewidth',0.75)
    end
%     text(figs(k(j)*2,fignum(j)),    2.5,    0.4 ,"r_k = " + num2str(round(1e-3*r_k_fit(curvenum(j)),sigdig(j))) + "^{+" + num2str(round(1e-3*r_k_upper_bound(curvenum(j)),sigdig(j))) + "}_{-" + num2str(round(1e-3*r_k_lower_bound(curvenum(j)),sigdig(j))) + "} kHz",'Units','centimeters','Color','m','FontSize',fontsize-1,'FontName',FontName)
    text(figs(k(j)*2,fignum(j)),    2.14 -(k(j)-1)*0.7,    0.27 ,"r_k = " + num2str(round(1e-3*r_k_fit(curvenum(j)),sigdig(j))) + " ± " + num2str(round(1e-3*(r_k_upper_bound(curvenum(j))+r_k_lower_bound(curvenum(j)))/2,sigdig(j)))+" kHz",'Units','centimeters','Color','m','FontSize',fontsize-1,'FontName',FontName)

    xlim([min(Freqs{curvenum(j)}) max(Freqs{curvenum(j)})])
    ylim([1e-25 6e-21])
%     ylim([min(abs(Work{curvenum(j)}(:)))-min(abs(Work{curvenum(j)}(:)))/10 max(abs(Work{curvenum(j)}(:)))+max(abs(Work{curvenum(j)}(:)))/2])
    
    axes(figs(k(j)*2-1,fignum(j)))

    for i=1:length(Forces{curvenum(j)})
        loglog(Freqs{curvenum(j)},Amplitude_Sum{curvenum(j)}(:,i),'Color',colors1(i,:),'Marker','.','MarkerSize',markersize)
        hold on
    end
    for r=1:curve_number(curvenum(j))
        theoretical=calculate_theoretical_curve(Freqs{curvenum(j)}, r_k_fit(curvenum(j))/(2*pi), l_0_fit(curvenum(j)), Forces{curvenum(j)}(r), kbT, 'amplitude');
        loglog(Freqs{j},theoretical,'--','color','m','linewidth',0.75)
    end
    xlim([min(Freqs{curvenum(j)}) max(Freqs{curvenum(j)})])
    ylim([1e-10 30e-9])

%     ylim([min(Amplitude_Sum{curvenum(j)}(:))-min(Amplitude_Sum{curvenum(j)}(:))/10 max(Amplitude_Sum{curvenum(j)}(:))+max(Amplitude_Sum{curvenum(j)}(:))/2])
    xticks([1e3 1e4 1e5])
    xticklabels({'10^0' '10^1' '10^2'})
    
        % Create colormap from colors
        colormap(figs(k(j),fignum(j)+3),colors);
        %colorbar
        axes(figs(k(j),fignum(j)+3))
        box(figs(k(j),fignum(j)+3),'on')
        colorbar=[0 10;0 10];
        surf(figs(k(j),fignum(j)+3),colorbar)
        view(2)
        shading interp
        textColorLow=text(figs(k(j),fignum(j)+3),-0.75,0.25,strcat("F_\Omega   ",num2str(round(min(Forces{curvenum(j)}*1e15))),"             ",num2str(round(max(Forces{curvenum(j)}*1e15))),' fN'),'Units','centimeters','Color','k','FontSize',fontsize-4,'FontName',FontName);
  
end

axes(figs(2,1))
yticks([1e-25 1e-24 1e-23 1e-22 1e-21])
yticklabels({'10^{-25}' '10^{-24}' '10^{-23}' '10^{-22}' '10^{-21}'})

axes(figs(1,1))
yticks([1e-10 1e-9 1e-8])
yticklabels({'10^{-10}' '10^{-9}' '10^{-8}'})

axes(figs(4,1))
yticks([1e-25 1e-24 1e-23 1e-22 1e-21])
yticklabels({'10^{-25}' '10^{-24}' '10^{-23}' '10^{-22}' '10^{-21}'})

axes(figs(3,1))
yticks([1e-10 1e-9 1e-8])
yticklabels({'10^{-10}' '10^{-9}' '10^{-8}'})

for j=[2,4]
    for i=1:3
        axes(figs(j,i))
        Landauerlimit=4*1.380649e-23*4.2*log(2); %factor 2 is to account for two processes
        plot([100 1000000],[Landauerlimit Landauerlimit],'LineStyle','- -','color','k','LineWidth',1)
    end
end

text(figs(2,3), 0.987316666666668, 2.90175  ,'4k_BTln2','Units','centimeter','Color','k','FontSize',fontsize-1,'FontName',FontName,'horizontalalignment','center');


%% loading batches function
function [Freqs,Amplitude_Sums,Forces,Works]=batchload(data,wantedmaxfreq,MinDeltaX)
    Freq=[];
    Amplitude_Sum=[];
    Force=[];
    Work=[];
    ErrorPlot=[];
    Amplitude_Out_of_Phase=[];
    Amplitude_In_Phase=[];
    for i=1:size(data,2)
        load(data{i})
        Freq=[Freq freqCorrected];
        Force=[Force FacCorrected(1,:)];
        Work=[Work WorkCorrected];
%         Amplitude_Sum_Corrected=sqrt(Amplitude_In_PhaseCorrected.^2+Amplitude_Out_of_PhaseCorrected.^2);
%         Amplitude_Sum=[Amplitude_Sum Amplitude_Sum_Corrected];
        ErrorPlot=[ErrorPlot Errorworkcalc];
        Amplitude_Out_of_Phase=[Amplitude_Out_of_Phase Amplitude_Out_of_PhaseCorrected];
        Amplitude_In_Phase=[Amplitude_In_Phase Amplitude_In_PhaseCorrected];
    end
    [Forces,b]=sort(Force);
%     Amplitude_Sums=Amplitude_Sum(:,b);
    Works=Work(:,b);
    Amplitude_Out_of_Phases=Amplitude_Out_of_Phase(:,b);
    Amplitude_In_Phases=Amplitude_In_Phase(:,b);

    [~,index_freq_Low]=min(abs(Freq(:,1)-wantedmaxfreq));
    Freqs=Freq(1:index_freq_Low,1);
%     Amplitude_Sums=Amplitude_Sums(1:index_freq_Low,:);
    Works=Works(1:index_freq_Low,:);
    Amplitude_Out_of_Phases=Amplitude_Out_of_Phases(1:index_freq_Low,:);
    Amplitude_In_Phases=Amplitude_In_Phases(1:index_freq_Low,:);
    

    for j=1:size(Freq,2)
        Error_OOP(:,j)=Amplitude_Out_of_Phases(:,j)>MinDeltaX'*2;
        Eroor_IP(:,j)=Amplitude_In_Phases(:,j)>MinDeltaX'*2;
    end
     Works=Works.*Error_OOP;
    Amplitude_Sums=sqrt((Amplitude_Out_of_Phases.^2).*Error_OOP+(Amplitude_In_Phases.^2).*Eroor_IP);
end


function theoretical = calculate_theoretical_curve(freq, r_k, l_0, force, kbT, data_type)
    % Calculate theoretical curve based on data type
    
    % Ensure force is a scalar
    if numel(force) > 1
        force = force(1);
    end
    
    % Ensure freq is a column vector
    if any(size(freq) ~= size(freq(:)))
        freq = freq(:);
    end
    
    if strcmp(data_type, 'amplitude')
        % Amplitude formula: A = (2*F*l_0^2*r_k/kbT) / sqrt(4*r_k^2 + omega^2)
        prefactor = 2 * force * (l_0^2) * r_k / kbT;
        theoretical = prefactor ./ sqrt(4 * (r_k^2) + (freq).^2);
    elseif strcmp(data_type, 'work')
        % Work formula: W = (2*pi*F^2*l_0^2*r_k*omega/kbT) / (4*r_k^2 + omega^2)
        prefactor = 2 * pi * (force^2) * (l_0^2) * r_k / kbT;
        theoretical = (prefactor .* freq) ./ (4 * (r_k^2) + (freq).^2);
    else
        error('data_type must be either "amplitude" or "work"');
    end
    
    % Ensure output is a column vector
    if size(theoretical, 2) > 1
        theoretical = theoretical(:);
    end
end