%% Figure 1 presentation 

clear
close all


% set figure
len=8; %cm
width=8.85; %cm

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
Xnum=1; %axis in X
Ynum=1; %axis in Y
% spaceX=(width-Xnum*X_size)/(Xnum+1);
% spaceY=(len-Ynum*Y_size)/(Ynum+1);
spaceX=1.7;
spaceY=0;
X_size=7;
factor=0.7;
Y_size=X_size*factor;
X0=0; %general offset
Y0=1.5;%general offset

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
            'YAxisLocation','left',...
            'Position',posfig{i,j});
        box(figs(i,j),'on');    
        hold(figs(i,j),'all');
    end
end

%% Text
ylabelWork=text(figs(1,1),-0.9,posfig{1,1}(4)/2,'{\Delta}F_0^{DC} (fN)','Units','centimeter','Rotation',90,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
% text(figs(1,2),-1.4,Y_size/2,strcat('Power Spectra ','(V/$\sqrt{Hz}$)'),'Interpreter','latex','Units','centimeter','Rotation',90,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center')

xlabel1=text(figs(1,1),posfig{1,1}(3)/2,-1,'Tip-to-Sample Distance (nm)','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
% xlabel2=text(figs(1,2),posfig{1,1}(3)/2,-1,'\omega (kHz)','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

% Title1=text(figs(1,1),posfig{1,1}(3)/2,posfig{1,1}(4)+0.5,'Telegraphic Noise Balancing','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
% Title2=text(figs(1,2),posfig{1,1}(3)/2,posfig{1,1}(4)+0.5,'Spectra F_0^{DC} dependence','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

% a=text(figs(1,1),0.1,0.3,'a','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName);
% b=text(figs(1,2),0.1,0.3,'b','Units','centimeter','Color',fontcolor,'FontSize',fontsize,'FontName',FontName);

%% data loading
Resistor=1000;
DistanceFromBridgeCenter=0.58e-6;
% Telegraphic Noise Balancing
% 200 nm 
V_ac_Telegraphic=0.325; %V
[Fac,~]=ForceCalculator(V_ac_Telegraphic,Resistor,DistanceFromBridgeCenter,1);
Frequency_Telegraphic=1; %Hz
V_dcDarkPlus200=(3.71+3.74)/2;
V_dcDarkMinus200=(3.53+3.59)/2;
V_dcBrightPlus200=(3.54+3.53)/2;
V_dcBrightMinus200=(3.41+3.41)/2;


V_200=[V_dcDarkPlus200 V_dcDarkMinus200 V_dcBrightPlus200 V_dcBrightMinus200];

% 300 nm
V_dcDarkPlus300=(3.70+3.70)/2;
V_dcDarkMinus300=(3.57+3.56)/2;
V_dcBrightPlus300=(3.56+3.56)/2;
V_dcBrightMinus300=(3.46+3.44)/2;

V_300=[V_dcDarkPlus300 V_dcDarkMinus300 V_dcBrightPlus300 V_dcBrightMinus300];

% 400 nm
V_dcDarkPlus400=3.72;
V_dcDarkMinus400=3.64;
V_dcBrightPlus400=3.60;
V_dcBrightMinus400=3.56;

V_400=[V_dcDarkPlus400 V_dcDarkMinus400 V_dcBrightPlus400 V_dcBrightMinus400];


VdcTelgraphic=[V_200;V_300;V_400];

dVdcTelgraphic=[abs(VdcTelgraphic(:,2)-VdcTelgraphic(:,1)) abs(VdcTelgraphic(:,3)-VdcTelgraphic(:,4))]./2;
ForceTelegraphic=zeros(size(dVdcTelgraphic,1),size(dVdcTelgraphic,2));

for i=1:size(dVdcTelgraphic,1)
    for j=1:size(dVdcTelgraphic,2)
        [Force,Iac]=ForceCalculator(dVdcTelgraphic(i,j),Resistor,DistanceFromBridgeCenter,0);
        ForceTelegraphic(i,j)=Force;
    end
end
DistanceFromSampleTelegraphicNoise=200:100:400;

% DC depanded spectra
DayHighRes="13";
MounthHighRes="May";
BatchNumHighRes=string(86:144);
Resistor=1000; %ohm
numberofexcitations=length(BatchNumHighRes);
directory=cd;
cutoff_i=regexp(directory,'codes and dat');
correctdir=strcat(directory(1:cutoff_i+12),'/Data/');
VdcSpectra=3.5:0.01:4.08;
for j=1:numberofexcitations
    FileName=strcat(correctdir,'TiltedVortex/Spectra_0.9_Excitaion',BatchNumHighRes(j));
    load(FileName)
    SpectraAll(j,:)=Spectra';
    Frequency(j)=LIA_frequency;
    V_ac(j)=LIA_amplitude;
    SpectraFreqs(j,:)=frequencies';
end
[Fac_spectra,~]=ForceCalculator(V_ac(1),Resistor,DistanceFromBridgeCenter,1);


%% ploting
% Color 
% Work
axes(figs(1,1))
plot(DistanceFromSampleTelegraphicNoise',ForceTelegraphic(:,1)*1e15,'.','MarkerSize',12)
hold on
plot(DistanceFromSampleTelegraphicNoise',ForceTelegraphic(:,2)*1e15,'.','MarkerSize',12)
colors = get(gca, 'ColorOrder');
for i = 1:2
    text(figs(1,1),0.7,1-i*0.3,sprintf('Well %d', i), 'Color', colors(i, :), 'FontSize', fontsize-2, 'FontName', FontName,'Units','centimeters');
end
xticks([200 300 400])
yticks([3 7 11])
ylim([2 12])
xlim([190 410])

% % Oscillation Amplitude
% axes(figs(1,2))
% set(gca,'XScale', 'log','YScale', 'log')
% 
% VdcSpectraForplot=[3.55 3.65 3.75 3.85 3.95 4.05];
% Resistor=1050;
% DistanceFromBridgeCenter=580e-9;
% [Fdc,~]=ForceCalculator(VdcSpectraForplot,Resistor,DistanceFromBridgeCenter,0);
% Fdc=round((Fdc-Fdc(4))*1e15);
% 
% for i=1:length(VdcSpectraForplot)
%     [~,ind]=find(round(VdcSpectra,2)==VdcSpectraForplot(i));
%     loglog(SpectraFreqs(ind,:),SpectraAll(ind,:))
%     hold on
% end
% colors2 = get(gca, 'ColorOrder');
% text(figs(1,2),X_size*0.5,Y_size-0.3,'F_0^{DC}:', 'Color', 'k', 'FontSize', fontsize-2, 'FontName', FontName,'Units','centimeters','HorizontalAlignment', 'center');
% for i = 1:length(Fdc)
%     text(figs(1,2),X_size*0.5,Y_size-0.15-(i+1)*0.3,strcat(string(Fdc(i)),' fN'), 'Color', colors2(i, :), 'FontSize', fontsize-2, 'FontName', FontName,'Units','centimeters','HorizontalAlignment', 'center');
% end
% 
% xlim([1e2 1e4])
% ylim([7e-7 7e-6])
% xticks([1e2 1e3 1e4])
% xticklabels([0.1 1 10])
% yticks([7e-7 7e-6])
% yticklabels({'7*10^{-7}','7*10^{-6}'})
