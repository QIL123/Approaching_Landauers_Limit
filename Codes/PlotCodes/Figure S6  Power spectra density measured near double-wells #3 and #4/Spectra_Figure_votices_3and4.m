%% load and plot vortex 25.4 Spectra

clear
 close all


% set figure
len=1.3; %cm
width=7; %cm

newfig=figure('NumberTitle', 'off', 'Name', 'Fit');
Position=[2 4.5 width+1 len+2];
clf
set(newfig,'Units','in')
set(newfig,'Position',Position,'Color',[1 1 1])
fontcolor='k';
linewidth=1;
linewidth_curve=1.25;
fontsize=12;
FontName='Arial';
Multiplyer3Layer=6;
%Multiplyer6Layer=2;


% plot a
Xnum=2; %axis in X
Ynum=1; %axis in Y
% spaceX=(width-Xnum*X_size)/(Xnum+1);
% spaceY=(len-Ynum*Y_size)/(Ynum+1);
spaceX=0;
spaceY=0;
X_size=width/Xnum-spaceX-0.4;
factor=0.7;
Y_size=X_size*factor;
X0=1.1; %general offset
Y0=0.7;%general offset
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
            'Units','in',...
            'YAxisLocation','left',...
            'Position',posfig{i,j});
        box(figs(i,j),'on');    
        hold(figs(i,j),'all');
    end
end

%% Text
ylabelX_Spectra4=text(figs(1,1),-0.5,Y_size/2,strcat('B({$\omega$})  ',' (T/$\sqrt{Hz}$)'),'Interpreter','latex','Units','inches','Rotation',90,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')
xlabelLow=text(figs(1,1),X_size/2,-0.45,'{\omega}/2\pi (kHz)','Units','in','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')
xlabelLow=text(figs(1,2),X_size/2,-0.45,'{\omega}/2\pi (kHz)','Units','in','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')
double_well3=text(figs(1,1),X_size/2,Y_size+0.3,'double-well #3','Units','in','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')
double_well4=text(figs(1,2),X_size/2,Y_size+0.3,'double-well #4','Units','in','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')
letterindex=0;
for j=1:Ynum
    for i=1:Xnum
        letterindex=letterindex+1;
        text(figs(j,i),posfig{1,1}(3)*0.03,Y_size-0.05*Y_size,char(96+letterindex),'Units','in','Rotation',2,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName)
    end
end
%% data loading
% loding the r_k dependance
DistanceFromBridgeCenter=60e-9;
Resistor=1000; %ohm

directory=cd;
cutoff_i=regexp(directory,'codes and dat');
runfolder=directory(1:cutoff_i+12);
cd(runfolder)
folder = runfolder+"/Codes/PlotCodes/Figure S6  Power spectra density measured near double-wells #3 and #4"; 
addpath(genpath(folder))

% zero excitation
zero_excitation_spectra_3=load(runfolder+"/Data/Vortex_3/Spectra_Zero_Excitation_442.mat");
zero_excitation_spectra_4=load(runfolder+"/Data/Vortex_4/Spectra_Zero_Excitation_180.mat");
[a_3, c_3, r_k_3, ~] = find_r_k(zero_excitation_spectra_3.frequencies, zero_excitation_spectra_3.Spectra, 110, 1e5, 0.95, 0, 0);
fit_line_3=(a_3 ./ (4 * (r_k_3 ^ 2) + (2 * pi * zero_excitation_spectra_3.frequencies) .^ 2)) + c_3;
[a_4, c_4, r_k_4, ~] = find_r_k(zero_excitation_spectra_4.frequencies, zero_excitation_spectra_4.Spectra, 110, 1e5, 0.65, 0, 0);
fit_line_4=(a_4 ./ (4 * (r_k_4 ^ 2) + (2 * pi * zero_excitation_spectra_4.frequencies) .^ 2)) + c_4;

%background
Backgroung_spectra_3=load(runfolder+"/Data/Vortex_3/Spectra_Background_426.mat");
Backgroung_spectra_4=load(runfolder+"/Data/Vortex_4/Spectra_Background_160.mat");
Tip_Response=0.0012e4; % V/T

%% ploting

axes(figs(1,1))
loglog(Backgroung_spectra_3.frequencies, Backgroung_spectra_3.Spectra./Tip_Response)
loglog(zero_excitation_spectra_3.frequencies, zero_excitation_spectra_3.Spectra./Tip_Response)
hold on
loglog(zero_excitation_spectra_3.frequencies,fit_line_3./Tip_Response,'--','LineWidth',0.5,'Color','k')
set(gca,'XScale','log','YScale','log')
yticks([1e-7 1e-6 1e-5 1e-4])
yticklabels({'1','10','100','1000'})
xticks([10,100,1000,10000,1e5])
xticklabels({'0.01','0.1','1','10','100'})
xlim([70,max(Backgroung_spectra_3.frequencies)])
ylim([5.5e-8,1.2e-6])
factor=text(figs(1,1),0,Y_size+0.15,'X10^{-7}','Units','in','Color','k','FontSize',fontsize,'FontName',FontName)
%line1=text(figs(2,1),1.4,Y_size-0.12,'a/(4r_k^2+(\Omega/2\pi)^2+c)','Units','in','Color','k','FontSize',10,'FontName',FontName)
line3=text(figs(1,1),1.77,Y_size-0.45,strcat('r_k=',num2str(round(abs(r_k_3)/(1000))), " ± ", "2",' kHz'),'Units','in','Color','k','FontSize',10,'FontName',FontName)
Spectra_zero_excitation3=text(figs(1,1),1.71,Y_size-0.25,'near the vortex','Units','in','Color',"#D95319",'FontSize',10,'FontName',FontName)
Spectra_background3=text(figs(1,1),1.8,Y_size-0.1,'background','Units','in','Color',"#0072BD",'FontSize',10,'FontName',FontName)

axes(figs(1,2))
loglog(Backgroung_spectra_4.frequencies, Backgroung_spectra_4.Spectra./Tip_Response)
loglog(zero_excitation_spectra_4.frequencies, zero_excitation_spectra_4.Spectra./Tip_Response)
hold on
loglog(zero_excitation_spectra_4.frequencies,fit_line_4./Tip_Response,'--','LineWidth',0.5,'Color','k')
set(gca,'XScale','log','YScale','log')
yticks([1e-7 1e-6 1e-5 1e-4])
yticklabels({})
xticks([10,100,1000,10000,1e5])
xticklabels({'0.01','0.1','1','10','100'})
xlim([70,max(Backgroung_spectra_3.frequencies)])
ylim([5.5e-8,1.2e-6])
factor=text(figs(1,2),0,Y_size+0.15,'X10^{-7}','Units','in','Color','k','FontSize',fontsize,'FontName',FontName)
%line1=text(figs(2,1),1.4,Y_size-0.12,'a/(4r_k^2+(\Omega/2\pi)^2+c)','Units','in','Color','k','FontSize',10,'FontName',FontName)
line4=text(figs(1,2),1.77,Y_size-0.45,strcat('r_k=',num2str(round(abs(r_k_4)/(1000))), " ± ", "1",' kHz'),'Units','in','Color','k','FontSize',10,'FontName',FontName)
Spectra_zero_excitation4=text(figs(1,2),1.71,Y_size-0.25,'near the vortex','Units','in','Color',"#D95319",'FontSize',10,'FontName',FontName)
Spectra_background4=text(figs(1,2),1.8,Y_size-0.1,'background','Units','in','Color',"#0072BD",'FontSize',10,'FontName',FontName)
