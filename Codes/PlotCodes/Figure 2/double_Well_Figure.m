%% Two well Figure

clear
close all


% set figure
len=0.35; %cm  figure 2 0.35 figure 5 0.45\0.4 tilted\stochastic
width=0.35; %cm figure 2 0.35 figure 5 0.55\0.4 tilted\stochastic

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
X_size=width/Xnum-0.1;
factor=0.8; % high tilted well 0.8 everything else 1
Y_size=X_size*factor;
X0=0.05; %general offset
Y0=0.05;%general offset
spaceX=0;
spaceY=0;
% posfig=[spaceX spaceY X_size  Y_size];
for i=1:Ynum
    for j=1:Xnum
        posfig(i,j)={[X0 Y0 X_size Y_size]};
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
MarkerSize1=3; % figure 2 3 figure 5 8
linewidth=0.5;
r_0=15e-9;
correlationLength=15e-9;
E_b=29*1.38e-23;
r=(-40:0.5:40)*1e-9;
F0=3.5e-15; %3.5 full tilt 0.6 stochastic resonanse

axes(figs(1,1))

% PotentialEnergya=-(E_b./(1+((r-r_0).^2)./correlationLength^2)+E_b./(1+((r+r_0).^2)./correlationLength^2));
% PotentialEnergya=PotentialEnergya-min(PotentialEnergya);
% plot(r,PotentialEnergya,'linewidth',linewidth,'Color','k')
% hold on
% xlim([-2.3e-8,2.3e-8])
% ylim([0,2e-22])
% plot(1.35e-8,0.22e-22,'.',MarkerSize=MarkerSize1,Color="#A2142F")

% % Balanced well
% PotentialEnergyc=-(E_b./(1+((r-r_0).^2)./correlationLength^2)+E_b./(1+((r+r_0).^2)./correlationLength^2));
% PotentialEnergyc=PotentialEnergyc-min(PotentialEnergyc);
% plot(r,PotentialEnergyc,'linewidth',linewidth,'Color','k')
% hold on
% xlim([-2.3e-8,2.3e-8])
% ylim([0,2e-22])
% plot(-1.35e-8,0.22e-22,'.',MarkerSize=MarkerSize1,Color="#A2142F")
% 
PotentialEnergyb=-(E_b./(1+((r-r_0).^2)./correlationLength^2)+E_b./(1+((r+r_0).^2)./correlationLength^2))+F0*r;
PotentialEnergyb=PotentialEnergyb-min(PotentialEnergyb);
plot(r,PotentialEnergyb,'linewidth',linewidth,'Color','k')
hold on
% xlim([-2.3e-8,2.3e-8])
% ylim([0,1.3e-22])
plot(-1.28e-8,0.25e-22,'.',MarkerSize=MarkerSize1,Color="#A2142F")

% high tilted well and stochastic left down
% PotentialEnergyb=-(E_b./(1+((r-r_0).^2)./correlationLength^2)+E_b./(1+((r+r_0).^2)./correlationLength^2))+F0*r;
% PotentialEnergyb=PotentialEnergyb-min(PotentialEnergyb);
% plot(r,PotentialEnergyb,'linewidth',linewidth,'Color','k')
% hold on
% xlim([-3e-8,2.3e-8]) % [-3e-8,2.3e-8] high tilted [-2.5e-8,2.3e-8] stochastic
% ylim([0,1.6e-22]) % 1.6e-22 for all
% plot(-1.65e-8,0.25e-22,'.',MarkerSize=MarkerSize1,Color="#A2142F")

% % high tilted well and stochastic right down
% PotentialEnergyb=-(E_b./(1+((r-r_0).^2)./correlationLength^2)+E_b./(1+((r+r_0).^2)./correlationLength^2))-F0*r;
% PotentialEnergyb=PotentialEnergyb-min(PotentialEnergyb);
% plot(r,PotentialEnergyb,'linewidth',linewidth,'Color','k')
% hold on
% xlim([-2.5e-8,2.3e-8]) % [-3e-8,2.3e-8] high tilted [-2.5e-8,2.3e-8] stochastic
% ylim([0,1.6e-22]) % 1.8e-22 highly tilted 1.6 stochastic
% plot(1.65e-8,0.25e-22,'.',MarkerSize=MarkerSize1,Color="#A2142F")



%% arrows
% linewidth=1;
 % Arrowab = annotation("arrow",'Position',[0.35,0.86,-0.05,-0.13],'LineWidth',linewidth);
%Arrowbc = annotation("arrow",'Position',[0.30,0.33,0.05,-0.13],'LineWidth',linewidth);
% Arrowcd = annotation("arrow",'Position',[0.64,0.2,0.05,0.13],'LineWidth',linewidth);
% Arrowda = annotation("arrow",'Position',[0.69,0.73,-0.05,0.13],'LineWidth',linewidth);
% 
