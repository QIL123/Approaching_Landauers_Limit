clear
close all
clc

% set figure
len=8.5; %cm
width=8.85; %cm

newfig=figure('NumberTitle', 'off', 'Name', 'Fit');
Position=[0.5 1.5 width len];
clf
set(newfig,'Units','centimeters')
set(newfig,'Position',Position,'Color',[1 1 1])
fontcolor='k';
linewidth=1;
fontsize=11;
FontName='Arial';


% plot a
Xnum=1; %axis in X
Ynum=2; %axis in Y
% spaceX=(width-Xnum*X_size)/(Xnum+1);
% spaceY=(len-Ynum*Y_size)/(Ynum+1);
spaceX=0;
spaceY=1.1;
X_size=7;
factor=0.4;
Y_size=X_size*factor;
X0=1.5; %general offset
Y0=0;%general offset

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

%% titles
xlabel1=text(figs(1,1),X_size/2,-0.8,'y ({\mum})','Units','centimeters','Rotation',0,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
xlabel2=text(figs(2,1),X_size/2,-0.8,'x ({\mum})','Units','centimeters','Rotation',0,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
YlabelinPhase=text(figs(1,1),-1.2,Y_size/2,'B_{DC}(y) (mT)','Units','centimeters','Rotation',90,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
YlabeloopPhase=text(figs(2,1),-1.2,Y_size/2,'B_{DC}(x) (mT)','Units','centimeters','Rotation',90,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');
% YlabelDC=text(figs(3,1),-1.2,Y_size/2,'B_{dc}(x) {mT}','Units','centimeters','Rotation',90,'Color',[0 0 0],'FontSize',fontsize,'FontName',FontName,'HorizontalAlignment', 'center');

letterindex=0;
for j=Ynum:-1:1
    for i=1:Xnum
        letterindex=letterindex+1;
        text(figs(j,i),0.1,Y_size-0.25,char(96+letterindex),'Units','centimeter','Rotation',2,'Color',fontcolor,'FontSize',fontsize,'FontName',FontName)
    end
end

%%
% fitting parameters 
TipResponse=-0.0012; % V/G Sample 2
Magnetic_offset=[0];
DistanceFromSample=0.28;  %distance from sample
r=0.4; %radios of exlotion in the image
DialationFactor=1;% our estimated strech in XY scanners when compared to optical or AFM data
phi_0=20.7;
TF_y_channel=10;
TF_x_channel=8;
DC_channel=2;
tipradious=0.242/2; %nm
miccomp=1;
showsurfaceplot=0;


t=[0:pi/20:2*pi]; %created to plot the radius of exclusion on the plots 
d=55; % thickness nm

%% Loading Data
% 
directory=cd;
cutoff_i=regexp(directory,'codes and dat');
runfolder=directory(1:cutoff_i+12);
cd(runfolder)
    folder = runfolder+"/Codes/SxmToMatlab"; 
    addpath(genpath(folder))
    folder=strcat(runfolder,'/Codes/PlotCodes/Figure S10  London penetration length measurement');
    addpath(genpath(folder))
%    PathName=strcat(runfolder,'\data\Mar\18\SXM\NbV00002002.sxm');
   PathName=strcat(runfolder,'/Codes/PlotCodes/Figure S10  London penetration length measurement/NbV00560004.sxm');

sxmFile1 = sxm.load.loadProcessedSxM(PathName);
header1=sxmFile1.header;
Scan_Pixels=sxmFile1.header.scan_pixels;
Scan_Range=sxmFile1.header.scan_range;
pixsize=Scan_Range(1)*1e6/Scan_Pixels(1); %in um
x=linspace(0,Scan_Range(1)*10^6,Scan_Pixels(1)); %in um
y=linspace(0,Scan_Range(2)*10^6,Scan_Pixels(2)); %in um
[X,Y]=meshgrid(x,y);   
DataDC=sxmFile1.channels(DC_channel).rawData;

DataDC=flipud(DataDC)/TipResponse;
M=DataDC;
if ~isempty(Magnetic_offset)
    M=M-Magnetic_offset;
end


%% crops around a point you select
if showsurfaceplot==1
    figure;surf(X,Y,M)
    m=mean(M(:));
    s=std(M(:));
    caxis([m-s m+s])
    caxis
    view(2);shading flat;
end
[ycut,xcut]=find(M==max(M(:)));
D=21;
er=1
while er & D>0
try
X=X(ycut-D:ycut+D,xcut-D:xcut+D);
Y=Y(ycut-D:ycut+D,xcut-D:xcut+D);
M=M(ycut-D:ycut+D,xcut-D:xcut+D);
er=0
catch
    D=D-1;
end
end

%% find peak
if showsurfaceplot==1
    figure;surf(X,Y,M)
    view(2);shading flat;
    axis square
end
[ycut,xcut]=find(M==max(M(:)));

xEx=X(1,xcut);
yEx=Y(ycut,1);

%Exclusion area
R=r+0.005; %[um]
R2=r-0.05; %[um]
sel=X*0;

for i=1:length(xEx)
    sel=sel+((xEx(i)-X).^2+(yEx(i)-Y).^2<R^2);
end
% substract plane
back=fit([X(sel==0),Y(sel==0)],M(sel==0),'poly11');
M=M-back(X,Y);
if showsurfaceplot==1
    figure;surf(X,Y,M)
    view(2);shading flat;
    axis image
end
xc=xEx;
yc=yEx;

if showsurfaceplot==1
    hold on
    plot3(xc,yc,(xc./xc)*(max(M(:)+1)),'o')
    hold off
end
Kernel= MaskGen(tipradious,X,0);

[coef,Err] = Pearlfit(M,X,Y,xc,yc,phi_0,DistanceFromSample,1,sel,Kernel)

%Setting coefs from the fit
PearlLength=coef(1);
if numel(coef)==2
Magnetic_offset=coef(2);
M=M-Magnetic_offset;
end

Lambda=sqrt(PearlLength*1e3*d/2);
[Bz,ConvBz] = pearlgen_no_mag(X,Y,xc,yc,PearlLength,DistanceFromSample,phi_0,Kernel);

%% plotting the data and the diviations
if showsurfaceplot==1
    figure(1515)
    subplot(1,3,1)
    surf(X,Y,M)% plotting data
    view(2);
    shading flat 
    hold on
    
    %marking the radius of exclusion on the data plot
    for i=1:length(xEx)
        plot3(xEx(i)+R*cos(t),yEx(i)+R*sin(t),R*cos(t)*0+abs(max(max(M)))*1.1,'k')
        plot3(xEx(i)+R2*cos(t),yEx(i)+R2*sin(t),R2*cos(t)*0+abs(max(max(M)))*1.1,'k')
        
        plot3(xEx(i)+r*cos(t),yEx(i)+r*sin(t),r*cos(t)*0+abs(max(max(M)))*1.1,'r')
        
        text(xEx(i),yEx(i),abs(max(max(M))),num2str(i))
        %plot3(xEx(i),yEx(i),abs(max(max(M))),'.','markersize',10,'color',[1 1 1]*0)
    end
    %plotting the error between the model and the data
    
    axis square
    hold off
    % axis off
    % figure(124)
    figure(1515)
    subplot(1,3,2)
    % surf(X(aa-l:aa+l,bb-l:bb+l),Y(aa-l:aa+l,bb-l:bb+l),M(aa-l:aa+l,bb-l:bb+l)-Bz(aa-l:aa+l,bb-l:bb+l))
    surf(X,Y,M-Bz)
    view(2);
    shading flat;
    caxis([min(min(M)) max(max(M))])
    axis square
    
    hold off
    
    %plotting the model with the numbers from the fit
    
    fig=figure(1515);
    subplot(1,3,3)
    % surf(X(aa-l:aa+l,bb-l:bb+l),Y(aa-l:aa+l,bb-l:bb+l),Bz(aa-l:aa+l,bb-l:bb+l))
    surf(X,Y,Bz)
    view(2);
    shading flat;
    fig.WindowState = 'maximized';
    
    caxis([min(min(M)) max(max(M))])
    axis square
    hold off
    %fn=sprintf('C:\\Users\\Desktop\\NbSe2\\NbSe2_Data\\Figures\\%s\\%s\\%s.jpg',Day,num_of_file_name_ending);
    
    figure(555)
    subplot(4,4,[1 2 5 6])
    surf(X,Y,M)
    shading interp
    title('Data')
    axis equal
    subplot(4,4,[3 4 7 8])
    surf(X,Y,ConvBz)
    shading interp
    title('Model')
    caxis([min(M(:)),max(M(:))])
    axis equal
    subplot(4,4,[9 10 13 14])
    surf(X,Y,M-ConvBz)
    shading interp
    title('Residuals')
    axis equal
    caxis([min(M(:)),max(M(:))])
    subplot(4,4,[11 12])
    title('Cross-Section')
    [~,bb]=find(X==xc,1);
    plot(X(1,:),M(:,bb))
    xlabel('y [\mum]')
    ylabel('B [G]')
    grid on
    axis([X(1,1) X(1,end) min(M(:)),max(M(:))+(max(M(:))/10)])
    hold on
    plot(X(1,:),ConvBz(:,bb))
    hold off
    legend('Data','Model')
    subplot(4,4,[15 16])
    title('Cross-Section')
    [aa,~]=find(Y==yc,1);
    plot(Y(:,1),M(aa,:))
    xlabel('x [\mum]')
    ylabel('B [G]')
    grid on
    axis([Y(1,1) Y(end,1) min(M(:)),max(M(:))+(max(M(:))/10)])
    hold on
    plot(Y(:,1),ConvBz(aa,:))
    legend('Data','Model')
    hold off

end


%% figure plottting 
colors1=colororder;

axes(figs(2,1))
[~,bb]=find(X==xc,1);
plot(X(1,:)-min(X(:)),M(:,bb)*1e-1,'Color',colors1(1,:))
hold on
axis([X(1,1)-min(X(:)) X(1,end)-min(X(:)) min(M(:))*1e-1,max(M(:))*1e-1+(max(M(:)*1e-1)/10)])
hold on
plot(X(1,:)-min(X(:)),ConvBz(:,bb)*1e-1,'Color',colors1(2,:))
hold off

xticks([0 0.7 1.4])


axes(figs(1,1))
[aa,~]=find(Y==yc,1);
plot(Y(:,1)-min(Y(:)),M(aa,:)*1e-1,'Color',colors1(1,:))
hold on
axis([Y(1,1)-min(Y(:)) Y(end,1)-min(Y(:)) min(M(:))*1e-1,max(M(:))*1e-1+(max(M(:)*1e-1)/10)])
hold on
plot(Y(:,1)-min(Y(:)),ConvBz(aa,:)*1e-1,'Color',colors1(2,:))
hold off
xticks([0 0.7 1.4])

Exptex=text(figs(2,1),X_size-1.7,Y_size-0.3,"Exp",'Units','centimeters','Rotation',0,'Color',colors1(1,:),'FontSize',fontsize-1,'FontName',FontName);
Modeltex=text(figs(2,1),X_size-1.7,Y_size-0.7,"Model",'Units','centimeters','Rotation',0,'Color',colors1(2,:),'FontSize',fontsize-1,'FontName',FontName);
lambdatex=text(figs(2,1),X_size-X_size*0.9,Y_size-0.5,"\lambda="+num2str(round(Lambda,-1))+" nm",'Units','centimeters','Rotation',0,'Color','k','FontSize',fontsize-1,'FontName',FontName);
% Lambdatex=text(figs(2,1),X_size-X_size*0.9,Y_size-0.9,"\Lambda="+num2str(round(PearlLength,1))+" {\mum}",'Units','centimeters','Rotation',0,'Color','k','FontSize',fontsize-1,'FontName',FontName);

