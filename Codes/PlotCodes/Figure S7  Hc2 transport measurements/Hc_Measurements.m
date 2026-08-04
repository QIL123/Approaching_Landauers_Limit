%% load and plot Hc measurements

clear
close all


% set figure
len=2.8; %inch
width=5; %inch

newfig=figure('NumberTitle', 'off', 'Name', 'Fit');
Position=[0.5 0.5 width len];
clf
set(newfig,'Units','in')
set(newfig,'Position',Position,'Color',[1 1 1])
fontcolor='k';
linewidth=1;
linewidth_curve=1.25;
fontsize=10;
FontName='Arial';
Multiplyer3Layer=6;
%Multiplyer6Layer=2;


% plot a
Xnum=2; %axis in X
Ynum=1; %axis in Y
% spaceX=(width-Xnum*X_size)/(Xnum+1);
% spaceY=(len-Ynum*Y_size)/(Ynum+1);
spaceX=0.6;
spaceY=0;
X0=0.6-spaceX;
Y0=0.5;%general offset
X_size=width/Xnum-spaceX-X0-0.02;
factor=1;
Y_size=X_size*factor;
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

posfig(3,1)={[X_size-0.15 1.015*Y_size+Y0 0.4*X_size 0.1]};
figs(3,1)=axes('Parent',newfig,...
    'ZColor',fontcolor,'YColor',[1 1 1],'XColor',fontcolor,...
    'LineWidth',0.1,...
    'FontSize',fontsize-1,...
    'Units','in',...
    'ytick',[],...
    'XAxisLocation','top',...
    'Position',posfig{3,1});
box(figs(3,1),'off');    
hold(figs(3,1),'all');

%% loading data
directory=cd;
cutoff_i=regexp(directory,'codes and dat');
location=strcat(directory(1:cutoff_i+12),'/Codes/PlotCodes/Figure S7  Hc2 transport measurements/Data/');

% Temperature

FileTemp=strcat(location,'Temperature_Check_Corresponding_to_Heater.txt');
TemperatureCheck=readtable(FileTemp);
HeaterTemp=TemperatureCheck.Temperature; % k
TcTemperature=8;
HighNormalization=HeaterTemp(end)/TcTemperature;
lowNormalization=1;
NormalizationFit=fit([1,11]',[lowNormalization,HighNormalization]','poly1');
CorrectedTemperatures=HeaterTemp./NormalizationFit(1:11);

% zero heating
File1=strcat(location,'Bridge H_{c2} Characterization zero heating.txt');
Hc1 = readtable(File1);
MagneticField1=Hc1.MagneticField*1e-4; %Tesla
SampleVoltage1=Hc1.SampleVoltage; %V
Temperature1=Hc1.Temperature; %prenormalization
SampleResistance1=SampleVoltage1./Hc1.Ib; %ohm

% zero heating
File2=strcat(location,'Bridge H_{c2} Characterization high heating 10 uA.txt');
Hc2 = readtable(File2);
MagneticField2=Hc2.MagneticField*1e-4; %Tesla
SampleVoltage2=Hc2.SampleVoltage; %V
Temperature2=Hc2.Temperature; %prenormalization
uniqueTemp=unique(Temperature2);
uniqueTemp(6)=[];
SampleResistance2=SampleVoltage2./Hc2.Ib; %ohm

%% Hc2
Hc2=[];
NormalResistance=73.62;
Criteria=0.9;
[~,index_0_Heating]=min(abs(SampleResistance1./NormalResistance-Criteria));
Hc2(1)=MagneticField1(index_0_Heating);

for i=1:length(uniqueTemp)
    indices=find(Temperature2==uniqueTemp(i));
    [~,index_with_Heating]=min(abs((SampleResistance2(Temperature2==uniqueTemp(i)))-Criteria*NormalResistance));
    Hc2(i+1)=MagneticField2(indices(index_with_Heating));
end
%%
axes(figs(1,1))

[colors]=PlotColorGenInterpolation(CorrectedTemperatures(1:end-1),1);

plot(MagneticField1,SampleResistance1,'Color',colors(1,:))
hold on
for i=1:length(uniqueTemp)
    plot(MagneticField2(Temperature2==uniqueTemp(i)),SampleResistance2(Temperature2==uniqueTemp(i)),'Color',colors(i+1,:))
end
text(figs(1,1),0.08,Y_size-0.08,'a','Units','in','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

text(figs(1,1),-0.4,Y_size/2,'R_{xx} (ohm)','Units','in','Color',[0 0 0],'Rotation',90,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
text(figs(1,1),X_size/2,-0.3,'{\mu_0}H_z (T)','Units','in','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
% Calculate limits
xmin = min(MagneticField1);
xmax = max(MagneticField1);
ymin = min(SampleResistance1);
ymax = max(SampleResistance1);

% Set x and y limits
xlim([xmin xmax]);
ylim([ymin - 0.01*ymax, ymax + 0.01*ymax]);

axes(figs(1,2))

plot(CorrectedTemperatures(1:end-1),Hc2,'.','MarkerSize',12)

% fits=polyfit(CorrectedTemperatures(1:end-1),Hc2,1);
% hold on
% plot(CorrectedTemperatures(1:end-1),fits(1)*CorrectedTemperatures(1:end-1)+fits(2))
% HcAt4_3=fits(1)*4.3+fits(2);

text(figs(1,2),0.08,Y_size-0.08,'b','Units','in','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
text(figs(1,2),-0.4,Y_size/2,'{H_{c2}} (T)','Units','in','Color',[0 0 0],'Rotation',90,'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
text(figs(1,2),X_size/2,-0.3,'T (k)','Units','in','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

axes(figs(3,1))
%surf([ones(34,1) ones(34,1)*2],[Force;Force]',[(1:size(Amplitude_Sumsorted,2))' (1:size(Amplitude_Sumsorted,2))'])
surf([CorrectedTemperatures CorrectedTemperatures],[ones(length(CorrectedTemperatures),1) ones(length(CorrectedTemperatures),1)*2],[(1:length(CorrectedTemperatures))' (1:length(CorrectedTemperatures))'])
% zlim([min(spaceX) max(spaceX)])
xlim([min(CorrectedTemperatures) max(CorrectedTemperatures)])
view(2)
shading interp
colormap(colors)
xticks([4.2 6 7.8])
xtickangle(0)
text(figs(3,1),0.850,0.25,'k','Units','in','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
text(figs(3,1),-0.1867,0.25,'T','Units','in','Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
