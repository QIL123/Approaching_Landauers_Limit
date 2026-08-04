%% Two well Figure

clear
close all
option=2;

% set figure
len=0.5; %cm
width=0.5; %cm

newfig=figure('NumberTitle', 'off', 'Name', 'Fit');
Position=[0.5 0.5 width len];
clf
set(newfig,'Units','in')
set(newfig,'Position',Position,'Color',[1 1 1])
fontcolor='k';
linewidth=1;
linewidth_curve=1.25;
fontsize=12;
FontName='David';
Multiplyer3Layer=6;
%Multiplyer6Layer=2;


% plot a
Xnum=1; %axis in X
Ynum=1; %axis in Y
% spaceX=(width-Xnum*X_size)/(Xnum+1);
% spaceY=(len-Ynum*Y_size)/(Ynum+1);
X_size=width;
factor=1;
Y_size=X_size*factor;
X0=0; %general offset
Y0=0;%general offset
spaceX=0;
spaceY=0;
% posfig=[spaceX spaceY X_size  Y_size];
for i=1:Ynum
    for j=1:Xnum
        x0=X0+spaceX*(j-1)+X_size*(j-1);
        y0=Y0;
        posfig(i,j)={[x0 y0 X_size Y_size]};
        figs(i,j)=axes('Parent',newfig,...
            'ZColor',fontcolor,'YColor',fontcolor,'XColor',fontcolor,...
            'LineWidth',linewidth,...
            'FontSize',fontsize,...
            'FontName',FontName,...
            'Color','none',...
            'Units','in',...
            'YAxisLocation','left',...
            'xColor','none',... 
            'yColor','none',...            
            'Position',posfig{i,j});
        box(figs(i,j),'off');    
        hold(figs(i,j),'all');
    end
end
%%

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
correctdir=strcat(runfolder,'/Codes/PlotCodes/Figure 6/resultsV5_21.mat');
[~,~,Force,~,~,x,Upot]=batchloadsimulation(correctdir);

%%
linewidth=0.5;

colors=colororder;

if option==1
    plot(x,Upot,'linewidth',linewidth,'Color','k')
    hold on
    xlim([-7.5,7.5])
    ylim([-335,-330])
elseif option==2
%    plot(x,0.75*Force*x+Upot,'linewidth',linewidth,'Color',colors(3,:))
    plot(x,0.75*Force*x+Upot,'linewidth',linewidth,'Color','k')
    hold on
    xlim([-7.5,7.5])
    ylim([-335,-330])
elseif option==3
    plot(x,1.5*Force*x+Upot,'linewidth',linewidth,'Color','k')
    hold on
    xlim([-7.5,7.5])
    ylim([-335,-330])
end


%%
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