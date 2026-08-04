%% Figure 1 presentation 
function Plotting_Eq_of_motion_fig

% set figure
len=8; %cm
width=18.3; %cm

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
Xnum=2; %axis in X
Ynum=2; %axis in Y
% spaceX=(width-Xnum*X_size)/(Xnum+1);
% spaceY=(len-Ynum*Y_size)/(Ynum+1);
spaceX=2;
spaceY=1.2;
X0=1.5; %left side offset
rightoffset=1;
Y0=1.5;%bottom offset
X_size=width/Xnum-spaceX/(Xnum)-X0/Xnum-rightoffset/Xnum;
factor=0.3;
Y_size=X_size*factor;
% posfig=[spaceX spaceY X_size  Y_size];
for i=1:Ynum
    for j=1:Xnum
        x0=X0+spaceX*(j-1)+X_size*(j-1);
        y0=Y0+spaceY*(i-1)+Y_size*(i-1);
        posfig(i,j)={[x0 y0 X_size Y_size]};
        figs(i,j)=axes('Parent',newfig,...
            'LineWidth',linewidth,...
            'Color','None',...
            'FontSize',fontsize-1,...
            'FontName',FontName,...
            'Units','centimeters',...
            'YAxisLocation','left',...
            'Position',posfig{i,j});
        box(figs(i,j),'on');    
        hold(figs(i,j),'all');
    end
end


%% Text
for j=1:Ynum
    y_label_left=text(figs(j,2),-0.9,Y_size/2,'l(t) (nm)','Units','centimeters','Rotation',90,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')
end

for j=1:Ynum
    y_label_left=text(figs(j,1),-1.1,Y_size/2,'l(t) (nm)','Units','centimeters','Rotation',90,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')
end

for i=1:Xnum
    y_label_right=text(figs(1,i),X_size+0.6,Y_size/2,'F(t) (fN)','Units','centimeters','Rotation',90,'Color','r','FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')
end

for i=1:Xnum
    x_label_bottom=text(figs(1,i),X_size/2,-0.8,'time','Units','centimeters','Rotation',0,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')
end

for i=1:Xnum
    x_label_top=text(figs(2,i),X_size/2,-0.7,'F(t) (fN)','Units','centimeters','Rotation',0,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')
end

Titleleft=text(figs(2,1),X_size/2,Y_size+0.4,'F_{\Omega}<F_c','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
Titlright=text(figs(2,2),X_size/2,Y_size+0.4,'F_{\Omega}>F_c','Units','centimeters','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

letterindex=0;
for j=[2]
    for i=1:2
        letterindex=letterindex+1;
        text(figs(j,i),posfig{1,1}(3)*0.03,posfig{1,1}(4)*0.85,char(96+letterindex),'Units','centimeter','Rotation',2,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName)
    end
end

for j=[1]
    for i=1:2
        letterindex=letterindex+1;
        text(figs(j,i),posfig{1,1}(3)*0.03,posfig{1,1}(4)*0.15,char(96+letterindex),'Units','centimeter','Rotation',2,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName)
    end
end
%% data loading

directory=cd;
cutoff_i=regexp(directory,'codes and dat');
correctdir_low_lim=strcat(directory(1:cutoff_i+12),'/Codes/Simulation/Equation_of_motion_sim_and_data/Equations_of_motion_low_force_lim.mat');
SimlowerForce=load(correctdir_low_lim)


correctdir_High_lim=strcat(directory(1:cutoff_i+12),'/Codes/Simulation/Equation_of_motion_sim_and_data/Equations_of_motion_high_force_lim.mat');
SimHigherForce=load(correctdir_High_lim)

%% ploting
axes(figs(1,1))

yyaxis left
plot(SimlowerForce.time,SimlowerForce.r(1:end-1)*1E9,'k')
hold on
ylim([10.4 11.5])
xticks([0 pi/SimlowerForce.w 2*pi/SimlowerForce.w 3*pi/SimlowerForce.w 4*pi/SimlowerForce.w 5*pi/SimlowerForce.w 6*pi/SimlowerForce.w])
xticklabels({'0','\pi/\Omega','2\pi/\Omega','3\pi/\Omega','4\pi/\Omega','5\pi/\Omega','6\pi/\Omega'})
yticks([10.5 11 11.5])

yyaxis right
plot(SimlowerForce.time,SimlowerForce.Fac*cos(SimlowerForce.w*SimlowerForce.time)*1E15,'Color','r','LineStyle','--')
set(gca,"YColor",'r')
ylim([-5 5])

axes(figs(1,2))

yyaxis left
plot(SimHigherForce.time,SimHigherForce.r(1:end-1)*1E9,'k')
hold on
ylim([-20 20])
xticks([0 pi/SimHigherForce.w 2*pi/SimHigherForce.w 3*pi/SimHigherForce.w 4*pi/SimHigherForce.w 5*pi/SimHigherForce.w 6*pi/SimHigherForce.w])
xticklabels({'0','\pi/\Omega','2\pi/\Omega','3\pi/\Omega','4\pi/\Omega','5\pi/\Omega','6\pi/\Omega'})
yticks([-20 0 20])

yyaxis right
plot(SimHigherForce.time,SimHigherForce.Fac*cos(SimHigherForce.w*SimHigherForce.time)*1E15,'Color','r','LineStyle','--')
set(gca,"YColor",'r')
ylim([-50 50])


axes(figs(2,1))
plot(SimlowerForce.Fac*cos(SimlowerForce.w*SimlowerForce.time)*1E15,SimlowerForce.r(1:end-1)*1E9,'k')
axis([-SimlowerForce.Fac*1E15 SimlowerForce.Fac*1E15 min(SimlowerForce.r*1E9) max(SimlowerForce.r(end-1)*1E9)])
yticks([10.4 10.6 10.8 11 11.2])
% arrows
x_data1 = -1;
[~,b]=min(abs(SimlowerForce.Fac*cos(SimlowerForce.w*SimlowerForce.time)*1e15-x_data1));
y_data1 =SimlowerForce.r(b)*1E9 ;
x_data2 = 1;
[~,b]=min(abs(SimlowerForce.Fac*cos(SimlowerForce.w*SimlowerForce.time)*1e15-x_data2));
y_data2 =SimlowerForce.r(b)*1E9 ;

dx=1;
[~,b]=min(abs(SimlowerForce.Fac*cos(SimlowerForce.w*SimlowerForce.time)*1e15-x_data1+dx));
dy=SimlowerForce.r(b)*1E9-y_data1;
quiver(x_data1, y_data1, -dx, dy, 0, 'MaxHeadSize', 0.5, 'Color', 'k', 'LineWidth', 0.1)
[~,b]=min(abs(SimlowerForce.Fac*cos(SimlowerForce.w*SimlowerForce.time)*1e15-x_data2-dx));
dy=SimlowerForce.r(b)*1E9-y_data2;
quiver(x_data2, y_data2, dx, dy, 0, 'MaxHeadSize', 0.5, 'Color', 'k', 'LineWidth', 0.1);


axes(figs(2,2))
plot(SimHigherForce.Fac*cos(SimHigherForce.w*SimHigherForce.time)*1E15,SimHigherForce.r(1:end-1)*1E9,'k')
axis([-SimHigherForce.Fac*1E15 SimHigherForce.Fac*1E15 min(SimHigherForce.r*1E9) max(SimHigherForce.r(end-1)*1E9)])
yticks([-10 0 10])
% arrows
x_data1 = -21.4564;
[~,b]=min(abs(SimHigherForce.Fac*cos(SimHigherForce.w*SimHigherForce.time)*1e15-x_data1));
y_data1 =SimHigherForce.r(b)*1E9 ;
x_data2 = 21.4564;
[~,b]=min(abs(SimHigherForce.Fac*cos(SimHigherForce.w*SimHigherForce.time)*1e15-x_data2));
y_data2 =SimHigherForce.r(b)*1E9 ;

dx=(-21.4564+21.5321);
[~,b]=min(abs(SimHigherForce.Fac*cos(SimHigherForce.w*SimHigherForce.time)*1e15-x_data1+dx));
dy=(SimHigherForce.r(b)*1E9-y_data1)/2;
quiver(x_data1, y_data1, -dx/2, dy, 0, 'MaxHeadSize', 1, 'Color', 'k', 'LineWidth', 0.1)
quiver(x_data2, y_data2, dx/2, -dy, 0, 'MaxHeadSize', 1, 'Color', 'k', 'LineWidth', 0.1);


end