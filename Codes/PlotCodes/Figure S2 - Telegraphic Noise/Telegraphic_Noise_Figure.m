%% Low dissipation vortex collection 

clear all 
close all


miccomp=1;% if working from microsoft computer 1 else mac
% set figure
len=5; %cm
width=10; %cm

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
Ynum=1; %axis in Y
% spaceX=(width-Xnum*X_size)/(Xnum+1);
% spaceY=(len-Ynum*Y_size)/(Ynum+1);
spaceX=0;
spaceY=1.5;
X_size=width/Xnum-spaceX-2;
factor=0.4;
Y_size=X_size*factor;
X0=1.5; %general offset
Y0=0;%general offset
SpaceYLines=2.5;
% posfig=[spaceX spaceY X_size  Y_size];
seperationbetween12=0.4;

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
ylabelWork=text(figs(1,1),-1.1,Y_size/2,'B(t) (\muT)','Units','centimeters','Rotation',90,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')
xlabelLow=text(figs(1,1),X_size/2,-1,'time (s)','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
% text(figs(1,1),posfig{1,1}(3)*0.05,posfig{1,1}(4)*0.9 ,'a','Units','centimeter','Color',fontcolor,'FontSize',fontsize-1,'FontName',FontName,'horizontalalignment','center');

%% Loading Data
% vortex 1 our guy 23.5

directory=cd;
cutoff_i=regexp(directory,'codes and dat');
runfolder=directory(1:cutoff_i+12);
cd(runfolder)

folder = runfolder+"/Codes/PlotCodes/Figure S2 - Telegraphic Noise"; 
addpath(genpath(folder))
addpath(runfolder+"/Codes/PlotCodes")
% Telegraphic Noise data
correctdir=strcat(folder,'/Background_Dataset.csv');
Timetrace_of_background=readmatrix(correctdir);
correctdir=strcat(folder,'/Telegraphic_Noise_Dadaset.csv');
Timetrace_of_TelegraphicNoise=readmatrix(correctdir);

time_background=Timetrace_of_background(:,1)-Timetrace_of_background(1,1);
B_dc_background=(Timetrace_of_background(:,2)-min(Timetrace_of_background(:,2))).*1e-3; %1e-3 mV to V 
time_telegraphic_noise=Timetrace_of_TelegraphicNoise(:,1)-Timetrace_of_TelegraphicNoise(1,1);
B_dc_telegraphic_noise=(Timetrace_of_TelegraphicNoise(:,2)-min(Timetrace_of_TelegraphicNoise(:,2))+(min(Timetrace_of_background(:,2))-min(Timetrace_of_TelegraphicNoise(:,2)))).*1e-3; %1e-3 mV to V 

Tip_Response=0.0012e4; % V/T
B_dc_background=(B_dc_background./Tip_Response)*1e6; % 1e6 T to umT
B_dc_telegraphic_noise=(B_dc_telegraphic_noise./Tip_Response)*1e6; % 1e6 T to umT
%% plot

axes(figs(1,1))
plot(time_telegraphic_noise,B_dc_telegraphic_noise)
hold on
plot(time_background,B_dc_background)
colors=colororder;

B_dc_telegraphic_noise=text(figs(1,1),0.2,2.4,'B_{DC} near the vortex','Units','centimeters','Color',colors(1,:),'FontSize',fontsize-3,'FontName',FontName);
B_dc_backgroundtext=text(figs(1,1),0.2,2.1,'B_{DC} background','Units','centimeters','Color',colors(2,:),'FontSize',fontsize-3,'FontName',FontName);

% ylim([0,40])
xlim([0,220])
% yticks([0,10,20,30,40])
% xticks([0,50,100])