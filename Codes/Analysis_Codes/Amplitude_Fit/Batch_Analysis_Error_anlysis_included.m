% this function runs from the main Codes_Organized folder
function Batch_Analysis

%% Parameters I need to set in advance
%need to change:
Vortexnumber='Vortex_3';
BatchNum=['125.txt'];
DistanceFromBridgeCenter=200e-9; % 1=320e-9, 2=380e-9, 3=200e-9, 4=40e-9, 5=1030e-9, 6=140e-9, 7=1500e-9, 8=250e-9, 9=40e-9, 10=0, TiltedVortex=50e-9
Freqsweep=1; % if freq sweeps plots freq sweeps else plots at bias sweep
NumberOfFreqsInSweep=26; % unless you change the length of the freq vector shouldn't change
extrascans=1;
problem=0;
rotatedbatch=0; % TiltedVortex batch 117
Resistor=1050; %ohm
relfreqstar=0; % if we start from 100 0 Hz freq or 500 2

directory=cd;
cutoff_i=regexp(directory,'codes and dat');
runfolder=directory(1:cutoff_i+12);
cd(runfolder)
folder = runfolder+"/Codes/Analysis_Codes/Amplitude_Fit"; 
addpath(genpath(folder))
folder = runfolder+"/Codes/SxmToMatlab"; 
addpath(genpath(folder))
addpath(runfolder+"/Codes/Analysis_Codes")
filename=runfolder+"/Data/Sample2Normalization";
load(filename)
folder = runfolder+"/Codes/PlotCodes" ;
addpath(folder)

FolderName=strcat(runfolder,'/Data/',Vortexnumber);
if problem==0
    LIA2infoName=strcat(FolderName,'\Info_LIA2_Batch_',BatchNum);
    LIA2info=readtable(LIA2infoName);
    LIA_sensitivity=LIA2info.Sensitivity2{end}; 
    LIA_sensitivity=str2num(LIA_sensitivity(1))*1e-3; %Volt
%     Vdc=LIA2info.DCAmplitude2(1);
%     Frequency=LIA2info.Frequency2(end);   
elseif problem==1
    LIA_sensitivity=0.002;
%     LIA2infoName=strcat(FolderName,'\Info_LIA2_Batch_',BatchNum);
%     LIA2info=readtable(LIA2infoName);    
%     VDC=LIA2info.Var15(end);
%     Frequency=LIA2info.Var9;    
end
    
DC_channel=2;
TF_x_channel=8; 
TF_y_channel=10;

InfoName=strcat(FolderName,'\Info_Batch_',BatchNum);
info=readtable(InfoName);
    

if problem==0
    % LIA_DC_Amplitude=info.DCVoltage;
    scannerextention=info.Z_Scan;
    Vrms=info.AC_Voltage; %V
    Frequency=info.Frequency;
%     Vdc=info.DCVoltage;
%    Phase=info.Phase_2;
elseif problem==1
    scannerextention=info.Var4;
    Vrms=info.Var24; %V
    Frequency=info.Var23;
%     Phase=info.Var22;
end

for i=1:size(Vrms,1)
    if rotatedbatch
        ImageName=info.Name{i};
        ImageName=ImageName(1:end-4)+".mat";
        PathName=strcat(FolderName,'/SXM/',ImageName);
        sxmFile1=load(PathName);
        header1=sxmFile1.sxmFile.header;
        Scan_Pixels=sxmFile1.sxmFile.header.scan_pixels;
        Scan_Range=sxmFile1.sxmFile.header.scan_range;
        pixsize=Scan_Range(1)*1e6/Scan_Pixels(1); %in um    
        DataDC=sxmFile1.sxmFile.channels(DC_channel).rawData;
        DataTFx=sxmFile1.sxmFile.channels(TF_x_channel).rawData*sqrt(2); % multipling by sqrt(2) because of LIA measurements
        DataTFy=sxmFile1.sxmFile.channels(TF_y_channel).rawData*sqrt(2); % multipling by sqrt(2) because of LIA measurements
    else
        if problem==0
            ImageName=info.Name{i};
        elseif problem==1
            ImageName=info.Var1{i};
        end
        PathName=strcat(FolderName,'/SXM/',ImageName);
        sxmFile1 = sxm.load.loadProcessedSxM(PathName);
        header1=sxmFile1.header;
        Scan_Pixels=sxmFile1.header.scan_pixels;
        Scan_Range=sxmFile1.header.scan_range;
        pixsize=Scan_Range(1)*1e6/Scan_Pixels(1); %in um
        DataDC=sxmFile1.channels(DC_channel).rawData;
        DataTFx=sxmFile1.channels(TF_x_channel).rawData*sqrt(2); % multipling by sqrt(2) because of LIA measurements
        DataTFy=sxmFile1.channels(TF_y_channel).rawData*sqrt(2); % multipling by sqrt(2) because of LIA measurements
    end

    x=linspace(0,Scan_Range(1)*10^6,Scan_Pixels(1)); %in um
    y=linspace(0,Scan_Range(2)*10^6,Scan_Pixels(2)); %in um
    [X,Y]=meshgrid(x,y);    
    DataDC=flipud(DataDC);
    DataTFx=flipud(DataTFx).*((LIA_sensitivity)/10);
    DataTFy=flipud(DataTFy).*((LIA_sensitivity)/10);
    [~,Force,~]=EnergyCalculator(Vrms(i),Resistor,DistanceFromBridgeCenter,1);

    % calculte the oschillation
    [dxx(i),dyx(i),Cx(i),dxy(i),dyy(i),Cy(i)]=get_Vortex_vibration_Channel_dependent(DataDC,DataTFx,DataTFy,x,y,0,0,FolderName,ImageName,Force,Frequency(i));

    AmplitudeofOschillationuofPhase(i)=sqrt(dxy(i)^2+dyy(i)^2);
    AngleofOutofPhase(i)=atan(dyy(i)/dxy(i)); 
    AmplitudeofOschillationinPhase(i)=sqrt(dxx(i)^2+dyx(i)^2);
    AngleofInPhase(i)=atan(dyx(i)/dxx(i)); 
    %calulate Work
    [Work(i),Fac(i),Iac(i)]=EnergyCalculator(Vrms(i),Resistor,DistanceFromBridgeCenter,dyy(i));
end
AmplitudeSum=sqrt(AmplitudeofOschillationinPhase.^2+AmplitudeofOschillationuofPhase.^2);
load(directory+"/Codes/ErrorEst/ErrorEstimation.mat")
colororder1=colororder;
colororder1=[colororder1;colororder1;colororder1;colororder1;colororder1;colororder1];
if Freqsweep
    WorkCorrected=[];
    Amplitude_In_PhaseCorrected=[];
    VrmsCorrected=[];
    freqCorrected=[];
    FacCorrected=[];
    Amplitude_Out_of_PhaseCorrected=[];
    AmplitudeSumCorrected=[];

    for i=1:(length(Frequency)/NumberOfFreqsInSweep)
        WorkCorrected(:,i)=Work(1+extrascans+NumberOfFreqsInSweep*(i-1):NumberOfFreqsInSweep*i+extrascans)./Normalizaiton(1+relfreqstar:NumberOfFreqsInSweep+relfreqstar);
        Amplitude_In_PhaseCorrected(:,i)=AmplitudeofOschillationinPhase(1+extrascans+NumberOfFreqsInSweep*(i-1):NumberOfFreqsInSweep*i+extrascans)./Normalizaiton(1:NumberOfFreqsInSweep);
        Amplitude_Out_of_PhaseCorrected(:,i)=AmplitudeofOschillationuofPhase(1+extrascans+NumberOfFreqsInSweep*(i-1):NumberOfFreqsInSweep*i+extrascans)./Normalizaiton(1:NumberOfFreqsInSweep);
        Errorworkcalc(:,i)=Amplitude_Out_of_PhaseCorrected(:,i)<MinDeltaX(1+relfreqstar:relfreqstar+NumberOfFreqsInSweep)'*2;
        VrmsCorrected(:,i)=Vrms(1+extrascans+NumberOfFreqsInSweep*(i-1):NumberOfFreqsInSweep*i+extrascans);
        freqCorrected(:,i)=Frequency(1+extrascans+NumberOfFreqsInSweep*(i-1):NumberOfFreqsInSweep*i+extrascans);
        FacCorrected(:,i)=Fac(1+extrascans+NumberOfFreqsInSweep*(i-1):NumberOfFreqsInSweep*i+extrascans);
        AmplitudeSumCorrected(:,i)=AmplitudeSum(1+extrascans+NumberOfFreqsInSweep*(i-1):NumberOfFreqsInSweep*i+extrascans)./Normalizaiton(1:NumberOfFreqsInSweep);
    end
    
    if ~exist(FolderName+"/AnalyzedBatch")
        mkdir(FolderName+"/AnalyzedBatch")
    end
% 
%    save(FolderName+"/AnalyzedBatch/Batch"+BatchNum(1:end-4)+"plotData_including_Error_Est.mat",'FacCorrected','Amplitude_In_PhaseCorrected','WorkCorrected','freqCorrected','VrmsCorrected','AmplitudeSumCorrected','Amplitude_Out_of_PhaseCorrected','dyy','ddyy',"Iac",'Errorworkcalc')
else

    figure(581)
    hold on
    plot(Fac,abs(Work),'.')
    title('Work as a function of Force Amplitude')
    figure(681)
    hold on
    plot(Fac,AmplitudeSum,'.')
     title('Ochillation Amplitude as a function of Force Amplitude')
%     figure(781)
%     hold on
%     plot(Fac,scannerextention,'.')
%     title('Scanner Extention as a function of Force Amplitude')

    if ~exist(FolderName+"\AnalyzedBatch")
        mkdir(FolderName+"\AnalyzedBatch")
    end
    save(FolderName+"\AnalyzedBatch\Batch"+BatchNum(1:end-4)+"plotData.mat",'Fac','AmplitudeofOschillationinPhase','Work','Frequency','Vrms','AmplitudeSum','AmplitudeofOschillationuofPhase','dyy')
    savefig(581,FolderName+"\AnalyzedBatch\Batch"+BatchNum(1:end-4)+"Work.fig")
    savefig(681,FolderName+"\AnalyzedBatch\Batch"+BatchNum(1:end-4)+"Amplitude_of_Ochillation.fig")
end
end