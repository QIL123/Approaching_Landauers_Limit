%% Low dissipation vortex collection 

clear
% close all

miccomp=1;% if working from microsoft computer 1 else mac
nocuvature=1; % decide if we plot the no curvature simulation or with curvature
fitcurvecolor='k'; %[27 120 55]/256
wantedfreqLow=150e3;
% set figure
len=8.5; %cm
width=18.3; %cm

newfig=figure('NumberTitle', 'off', 'Name', 'Fit2');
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
Xnum=4; %axis in X
Ynum=2; %axis in Y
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
seperationbetween12=0.4;

for i=1:2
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

ysizecolormap=Y_size*0.04;
yPOScolormap=2*Y_size+Y0+0.05;


posfig(1,5)={[1*X_size+X0-X_size*0.3 yPOScolormap X_size*0.3 ysizecolormap]};
figs(1,5)=axes('Parent',newfig,...
    'ZColor',fontcolor,'XColor','none','YColor','none',...
    'LineWidth',linewidth,...
    'FontSize',fontsize,...
    'FontName',FontName,...
    'Units','centimeters',...
    'Position',posfig{1,5});
box(figs(1,5),'on');    
hold(figs(1,5),'all');

posfig(1,6)={[2*X_size+X0-X_size*0.3 yPOScolormap X_size*0.3 ysizecolormap]};
figs(1,6)=axes('Parent',newfig,...
    'ZColor',fontcolor,'XColor','none','YColor','none',...
    'LineWidth',linewidth,...
    'FontSize',fontsize,...
    'FontName',FontName,...
    'Units','centimeters',...
    'Position',posfig{1,6});
box(figs(1,6),'on');    
hold(figs(1,6),'all');


posfig(1,7)={[3*X_size+X0+seperationbetween12-X_size*0.3 yPOScolormap X_size*0.3 ysizecolormap]};
figs(1,7)=axes('Parent',newfig,...
    'ZColor',fontcolor,'XColor','none','YColor','none',...
    'LineWidth',linewidth,...
    'FontSize',fontsize,...
    'FontName',FontName,...
    'Units','centimeters',...
    'Position',posfig{1,7});
box(figs(1,7),'on');    
hold(figs(1,7),'all');

posfig(1,8)={[4*X_size+X0+seperationbetween12-X_size*0.3 yPOScolormap X_size*0.3 ysizecolormap]};
figs(1,8)=axes('Parent',newfig,...
    'ZColor',fontcolor,'XColor','none','YColor','none',...
    'LineWidth',linewidth,...
    'FontSize',fontsize,...
    'FontName',FontName,...
    'Units','centimeters',...
    'Position',posfig{1,8});
box(figs(1,8),'on');    
hold(figs(1,8),'all');


%% Text
ylabelWork=text(figs(2,1),-1.4,Y_size/2,'Work (J)','Units','centimeters','Rotation',90,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')
ylabelX_IP=text(figs(1,1),-1.4,Y_size/2,'{l_{\Omega}} (m)','Units','centimeters','Rotation',90,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')

xlabelLow=text(figs(1,1),X_size/2,-1,'\Omega/2{\pi} (kHz)','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
xlabelmid=text(figs(1,2),X_size/2,-1,'\Omega/2{\pi} (kHz)','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
xlabelmid=text(figs(1,3),X_size/2,-1,'\Omega/2{\pi} (kHz)','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
xlabelmid=text(figs(1,4),X_size/2,-1,'\Omega/2{\pi} (kHz)','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

Title12=text(figs(2,1),X_size*0.65,Y_size+1.35,'double-well #3','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName);
Title1=text(figs(2,1),X_size/2,Y_size+0.8,'Experiment','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
Title2=text(figs(2,2),X_size/2,Y_size+0.8,' Simulation','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

Title12=text(figs(2,3),X_size*0.65,Y_size+1.35,'double-well #4','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName);
Title1=text(figs(2,3),X_size/2,Y_size+0.8,'Experiment','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
Title2=text(figs(2,4),X_size/2,Y_size+0.8,' Simulation','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
letterindex=0;
for j=[1 2]
    for i=1:2
        letterindex=letterindex+1;
        text(figs(j,i),posfig{1,1}(3)*0.03,posfig{1,1}(4)*0.09,char(96+letterindex),'Units','centimeter','Rotation',2,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName)
    end
end

for j=[1 2]
    for i=3:4
        letterindex=letterindex+1;
        text(figs(j,i),posfig{1,1}(3)*0.03,posfig{1,1}(4)*0.09,char(96+letterindex),'Units','centimeter','Rotation',2,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName)
    end
end
%% Loading Data
% vortex 1 our guy 23.5
% 
directory=cd;
cutoff_i=regexp(directory,'codes and dat');
runfolder=directory(1:cutoff_i+12);
cd(runfolder)


load(runfolder+"/Codes/ErrorEst/ErrorEstimation.mat")
folder = runfolder+"/Codes/PlotCodes/Figure 5"; 
addpath(genpath(folder))
addpath(runfolder+"/Codes/PlotCodes")
correctdir={};
Freqs={};
Amplitude_Sum={};
Forces={};
Work={};
% experiment double well 4
correctdir{1}=strcat(runfolder,'/Data/Vortex_4/AnalyzedBatch/Batch122plotData_including_Error_Est.mat');
[Freqs{3},Amplitude_Sum{3},Forces{3},Work{3}]=batchloadexp(correctdir,wantedfreqLow,MinDeltaX);
% experiment double well 3
correctdir{1}=strcat(runfolder,'/Data/Vortex_3/AnalyzedBatch/Batch123plotData_including_Error_Est.mat');
correctdir{2}=strcat(runfolder,'/Data/Vortex_3/AnalyzedBatch/Batch124plotData_including_Error_Est.mat');
correctdir{3}=strcat(runfolder,'/Data/Vortex_3/AnalyzedBatch/Batch125plotData_including_Error_Est.mat');
[Freqs{1},Amplitude_Sum{1},Forces{1},Work{1}]=batchloadexp(correctdir,wantedfreqLow,MinDeltaX);
% simulation double well 4 no curvature simulation
correctdir={};
correctdir{1}=strcat(runfolder,'/Codes/Simulation_org/No Curvature/Vortex4/resultsV4_34.mat'); % low dissipation
% simulation double well 3 no curvature simulation
correctdir{2}=strcat(runfolder,'/Codes/Simulation_org/No Curvature/Vortex3/resultsV4_35.mat'); % low dissipation
for i=1:length(correctdir)
    [Freqsraw{i},Amplitude_Sumraw{i},Forcesraw{i},Workraw{i},rk_input{i}]=batchloadsimulation(correctdir{i});
end

    Freqs{2}=Freqsraw{2};
    Amplitude_Sum{2}=Amplitude_Sumraw{2}*1e-9;
    Work{2}=Workraw{2}*1e-21;
    Forces{2}=Forcesraw{2}*1e-12;

    Freqs{4}=Freqsraw{1};
    Amplitude_Sum{4}=Amplitude_Sumraw{1}*1e-9;
    Work{4}=Workraw{1}*1e-21;
    Forces{4}=Forcesraw{1}*1e-12;

    r_k_fit=[4900 1041.4 3057 6180];
    r_k_lower_bound=[800 0 300 100];
    r_k_upper_bound=[1100 200 400 100];
    l_0_fit1=[3.93 1.98]*1e-9; %[amp work]
    
    
    l_0_fit1=[3.93 1.98]*1e-9; %[amp work]
    l_0_lower_1=[0.1 0.1]*1e-9; %[amp work]
    l_0_upper_1=[0.1 0.1]*1e-9; %[amp work]
    
    l_0_fit=[3.31 6.61 6.09]*1e-9;
    l_0_lower_bound=[0.1 0.1 0.1]*1e-9;
    l_0_upper_bound=[0.1 0.1 0.1]*1e-9;
    curve_number=[13 2 3 1];

Temp=4.2;
kb=1.38e-23;
kbT=kb*Temp;
markersize=8;
%% plotting
for j=1:length(Freqs)
    [colors1]=PlotColorGenInterpolation(Forces{j},1);
    [colors]=PlotColorGen(length(Forces{j}),1);
    
    axes(figs(2,j))
    if j==1
        for i=2:4:length(Forces{j})
            loglog(Freqs{j},abs(Work{j}(:,i)),'Color',colors1(i,:),'Marker','.','MarkerSize',markersize)
            hold on
        end
        for k=2:4:curve_number(j)
            theoretical = calculate_theoretical_curve(Freqs{j}, r_k_fit(1)/(2*pi), l_0_fit1(2), Forces{j}(k), kbT, 'work')
            loglog(Freqs{j},theoretical,'--','color','m','linewidth',0.5)
        end
        text(figs(2,j),    0.55,    0.3327 ,"r_k = " + num2str(round(1e-3*r_k_fit(j),0)) + " ± " + num2str(round(1e-3*(r_k_upper_bound(j)+r_k_lower_bound(j))/2,0)) + " kHz",'Units','centimeters','Color','m','FontSize',fontsize-1,'FontName',FontName)
    
    elseif j==4
        for i=1:length(Forces{j})
            loglog(Freqs{j},abs(Work{j}(:,i)),'Color',colors1(i,:),'Marker','.','MarkerSize',markersize)
            hold on
        end
        for k=1:curve_number(j)
            theoretical = calculate_theoretical_curve(Freqs{j}, r_k_fit(j)/(2*pi), l_0_fit(j-1), Forces{j}(k), kbT, 'work')
            loglog(Freqs{j},theoretical,'--','color','m','linewidth',0.75)
        end
            text(figs(2,j),    0.55,    0.3327 ,"r_k = " + num2str(round(1e-3*r_k_fit(j),1)) + " ± " + num2str(round(1e-3*(r_k_upper_bound(j)+r_k_lower_bound(j))/2,1)) + " kHz",'Units','centimeters','Color','m','FontSize',fontsize-1,'FontName',FontName)
    else
        for i=[1,2:2:length(Forces{j})]
            loglog(Freqs{j},abs(Work{j}(:,i)),'Color',colors1(i,:),'Marker','.','MarkerSize',markersize)
            hold on
        end
        for k=[1,2:2:curve_number(j)]
            theoretical = calculate_theoretical_curve(Freqs{j}, r_k_fit(j)/(2*pi), l_0_fit(j-1), Forces{j}(k), kbT, 'work')
            loglog(Freqs{j},theoretical,'--','color','m','linewidth',0.75)
        end
        if j==2
            text(figs(2,j),    0.55,    0.3327 ,"r_k = " + num2str(round(1e-3*r_k_fit(j),1)) + ".0"+" ± " + num2str(round(1e-3*(r_k_upper_bound(j)+r_k_lower_bound(j))/2,1)) + " kHz",'Units','centimeters','Color','m','FontSize',fontsize-1,'FontName',FontName)
        else
            text(figs(2,j),    0.55,    0.3327 ,"r_k = " + num2str(round(1e-3*r_k_fit(j),1)) + " ± " + num2str(round(1e-3*(r_k_upper_bound(j)+r_k_lower_bound(j))/2,1)) + " kHz",'Units','centimeters','Color','m','FontSize',fontsize-1,'FontName',FontName)
        end                    
    end
    freqmin=max([10 min(Freqs{j})]);    

    xlim([freqmin max(Freqs{j})])
    ylim([1e-26 5e-21])
%     ylim([min(abs(Work{curvenum(j)}(:)))-min(abs(Work{curvenum(j)}(:)))/10 max(abs(Work{curvenum(j)}(:)))+max(abs(Work{curvenum(j)}(:)))/2])

    
    axes(figs(1,j))
    if j==1
        for i=2:4:length(Forces{j})
            loglog(Freqs{j},Amplitude_Sum{j}(:,i),'Color',colors1(i,:),'Marker','.','MarkerSize',markersize)
            hold on
        end
        for k=2:4:curve_number(j)
            theoretical = calculate_theoretical_curve(Freqs{j}, r_k_fit(j)/(2*pi), l_0_fit1(1), Forces{j}(k), kbT, 'amplitude')
            loglog(Freqs{j},theoretical,'--','color','m','linewidth',0.5)
        end
    elseif j==4
        for i=1:length(Forces{j})
            loglog(Freqs{j},Amplitude_Sum{j}(:,i),'Color',colors1(i,:),'Marker','.','MarkerSize',markersize)
            hold on
        end
        for k=1:curve_number(j)
            theoretical = calculate_theoretical_curve(Freqs{j}, r_k_fit(j)/(2*pi), l_0_fit(j-1), Forces{j}(k), kbT, 'amplitude')
            loglog(Freqs{j},theoretical,'--','color','m','linewidth',0.5)
        end
    else
        for i=[1,2:2:length(Forces{j})]
            loglog(Freqs{j},Amplitude_Sum{j}(:,i),'Color',colors1(i,:),'Marker','.','MarkerSize',markersize)
            hold on
        end
        for k=[1,2:2:curve_number(j)]
            theoretical = calculate_theoretical_curve(Freqs{j}, r_k_fit(j)/(2*pi), l_0_fit(j-1), Forces{j}(k), kbT, 'amplitude')
            loglog(Freqs{j},theoretical,'--','color','m','linewidth',0.5)
        end       
    end
    ylim([1e-11 3e-8])
    xlim([freqmin max(Freqs{j})])
%     text(figs(1,j),    0.55,    0.3327 ,"r_k = " + num2str(round(1e-3*2*pi*r_k_amplitude_fit1(j),1))+" kHz",'Units','centimeters','Color','m','FontSize',fontsize-1,'FontName',FontName)

%     ylim([min(Amplitude_Sum{curvenum(j)}(:))-min(Amplitude_Sum{curvenum(j)}(:))/10 max(Amplitude_Sum{curvenum(j)}(:))+max(Amplitude_Sum{curvenum(j)}(:))/2])
    xticks([50 500 5000 50000])
    xticklabels({'0.05' '0.5' '5' '50'})

        % Create colormap from colors
        colormap(figs(1,j+4),colors);
        %colorbar
        axes(figs(1,j+4))
        box(figs(1,j+4),'on')
        colorbar=[0 10;0 10];
        surf(figs(1,j+4),colorbar)
        view(2)
        shading interp
        if j<3
            textColorLow=text(figs(1,j+4),-0.8,0.25,strcat("F_\Omega   ",num2str(round(min(Forces{j}*1e15))),"    ",num2str(round(max(Forces{j}*1e15))),' fN'),'Units','centimeters','Color','k','FontSize',fontsize-2,'FontName',FontName);
        else
            textColorLow=text(figs(1,j+4),-0.8,0.25,strcat("F_\Omega   ",num2str(round(min(Forces{j}*1e15))),"      ",num2str(round(max(Forces{j}*1e15))),' fN'),'Units','centimeters','Color','k','FontSize',fontsize-2,'FontName',FontName);
        end            
end

axes(figs(2,1))
yticks([1e-25 1e-24 1e-23 1e-22 1e-21 1e-20])
yticklabels({'10^{-25}' '10^{-24}' '10^{-23}' '10^{-22}' '10^{-21}' '10^{-20}'})
Landauerlimit=4*1.380649e-23*4.2*log(2); %factor 2 is to account for two processes
plot([100 1000000],[Landauerlimit Landauerlimit],'LineStyle','- -','color','k','LineWidth',1.5)
text(figs(2,1), 0.987316666666668, 2.4  ,'4k_BTln2','Units','centimeter','Color','k','FontSize',fontsize-1,'FontName',FontName,'horizontalalignment','center');

axes(figs(1,1))
yticks([1e-10 1e-9 1e-8])
yticklabels({'10^{-10}' '10^{-9}' '10^{-8}'})
% sgtitle('Figure 4 old analysis')
%% loading batches function
function [Freqs,Amplitude_Sums,Forces,Works]=batchloadexp(data,wantedmaxfreq,MinDeltaX)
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


function [Freqs,Amplitude_Sums,Forces,Works,rk_input]=batchloadsimulation(data)
    load(data)
    Freqs=Omega;
    Forces=F0;
    Works= WfF;
    Amplitude_Sums=dXfF;
    nu=nu;
    Eb=Eb;
    beta=beta;
    rk_input=nu*exp(-Eb*beta);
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
