%% 28.5.24 Hc Measurements

addpath(genpath('C:\Users\Owner\Dropbox\Scripts\4K project\Nb vortex Dissipation'))
Chraterization_Title={'Ib','SampleVoltage','MagneticField','Temperature'};
Characterization_Name=General.Add_Time2File('Bridge H_{c2} Characterization high heating 10 uA');
General.File_Make(Characterization_Name,Chraterization_Title);

magnetinstnum=1;
KeithleyHeaterNum=3; 
KeithleyVoltageMeasNum=22;

NumberofTemperatures=11;

Vbias=2; %Voltage applied to sample
Resistor=2e5;
IBias=Vbias/Resistor;

ITc=0.0322; %Heater Voltage compatible with sample Tc
%VTeamperature=0;
ITeamperature=sqrt(linspace(0,ITc^2,NumberofTemperatures));
FinelField=25000; 
Temperature=linspace(4.2,8,NumberofTemperatures);
% Temperature=linspace(4.2,9.2,NumberofTemperatures);
% Keithley.Set(KeithleyCurrentNum,Vbias)

for i=2:length(ITeamperature)-5
    Magnet.Set_Rates(1)
    Magnet.Set(1,0,1)
    Magnet.Set_Rates(5)
    Keithley.Set_Current(KeithleyHeaterNum,ITeamperature(i))
    Magnet.Set(magnetinstnum,FinelField,2)
    while 1
        Mag=Magnet.Get(magnetinstnum)
        SampleVoltage=Keithley.Get(KeithleyVoltageMeasNum)
        General.Save(Characterization_Name,{IBias,SampleVoltage,Mag,Temperature(i)})
        FieldDelta=FinelField-Mag;
        if abs(FieldDelta)<3
            break
        end
    end
    Magnet.Stop(magnetinstnum)
    pause(1)
    
end

Magnet.Set_Rates(1)
Magnet.Set(1,0,0)
Keithley.Set_Current(KeithleyHeaterNum,0)

figure(2)
hold on
Characterization=readtable(Characterization_Name);
MagneticField=Characterization.MagneticField;
SampleVoltage=Characterization.SampleVoltage;
Temperature1=Characterization.Temperature;
SampleResistance=SampleVoltage/(IBias);
plot(MagneticField(find(Temperature1==round(Temperature(2),2)))/10000,SampleResistance(find(Temperature1==round(Temperature(2),2))),'.')
plot(MagneticField(find(Temperature1==round(Temperature(3),2)))/10000,SampleResistance(find(Temperature1==round(Temperature(3),2))),'.')
plot(MagneticField(find(Temperature1==round(Temperature(4),2)))/10000,SampleResistance(find(Temperature1==round(Temperature(4),2))),'.')
plot(MagneticField(find(Temperature1==round(Temperature(5),2)))/10000,SampleResistance(find(Temperature1==round(Temperature(5),2))),'.')
plot(MagneticField(find(Temperature1==round(Temperature(6),2)))/10000,SampleResistance(find(Temperature1==round(Temperature(6),2))),'.')
legend([string(Temperature(6:10)),string(Temperature(2:6))])
title('Sample resistance Vs Magnetic Field with 10uA current through the sample')
ylabel('Resistance (ohm)')
xlabel('Magnetic Field (T)')


%%

NormalResistance=73.62;
Criteria=0.9;

HcChracteriztionTemperatureDependent=readtable('C:\Users\Owner\Google Drive\4K microscope\data\2024\May\28\Bridge H_{c2} Characterization high heating 10 uA.txt');
HcChracteriztion4_2K=readtable('C:\Users\Owner\Google Drive\4K microscope\data\2024\May\28\Bridge H_{c2} Characterization zero heating.txt');
SampleVoltageTemperatures=HcChracteriztionTemperatureDependent.SampleVoltage;
Temperatures=HcChracteriztionTemperatureDependent.Temperature;
IbiasTemperatures=HcChracteriztionTemperatureDependent.Ib;
MagneticFieldTemperatures=HcChracteriztionTemperatureDependent.MagneticField;

MagneticField4_2K=HcChracteriztion4_2K.MagneticField./10000;
SampleVoltage4_2K=HcChracteriztion4_2K.SampleVoltage;
Ibias4_2K=HcChracteriztion4_2K.Ib;
SampleResistance4_2K=SampleVoltage4_2K./Ibias4_2K;

[~,indexCriteriaResistance]=min(abs(SampleResistance4_2K./NormalResistance-Criteria));
Hc2(1)=MagneticField4_2K(indexCriteriaResistance);
Temperaturessectioned(1)=4.2;
b=0;
j=1;
for i=1:length(Temperatures)
    if b~=Temperatures(i)
        startingindex(j)=i;
        b=Temperatures(i);
        j=j+1;
    end
end

SampleResistanceTemperaturessectioned={};
Temperaturessectioned=[];
MagneticFieldTemperaturessectioned={};

for i=1:(length(startingindex))
    if i~=10
        SampleResistanceTemperaturessectioned{i}=SampleVoltageTemperatures(startingindex(i):(startingindex(i+1)-1))./IbiasTemperatures(1);
        Temperaturessectioned(i+1)=Temperatures(startingindex(i));
        MagneticFieldTemperaturessectioned{i}=MagneticFieldTemperatures(startingindex(i):(startingindex(i+1)-1))./10000;
        [~,indexCriteriaResistance]=min(abs(SampleResistanceTemperaturessectioned{i}./NormalResistance-Criteria));
        Hc2(i+1)=MagneticField4_2K(indexCriteriaResistance);
    else
        Temperaturessectioned(i+1)=Temperatures(startingindex(i));
        SampleResistanceTemperaturessectioned{i}=SampleVoltageTemperatures(startingindex(i):end)./IbiasTemperatures(1);
        MagneticFieldTemperaturessectioned{i}=MagneticFieldTemperatures(startingindex(i):end)./10000;
        [~,indexCriteriaResistance]=min(abs(SampleResistanceTemperaturessectioned{i}./NormalResistance-Criteria));
        Hc2(i+1)=MagneticField4_2K(indexCriteriaResistance);
    end
end

[~,b]=sort(Temperaturessectioned);
for i=1:length(Temperaturessectioned)
    Hc2sorted(i)=Hc2(b(i));
    Temperaturessorted(i)=Temperaturessectioned(b(i))
end

Temperatures=readtable('C:\Users\Owner\Google Drive\4K microscope\data\2024\May\29\Temperature_Check_Corresponding_to_Heater.txt');

figure(22)
plot((1:11)',Temperatures.Temperature,'.')
hold on
plot(fitTemperatureNormalization1(1:11))

TcTemperature=8;

HighNormalization=Temperatures.Temperature(11)/TcTemperature;
lowNormalization=Temperatures.Temperature(1)/4.2;
NormalizationFit=fit([1,11]',[lowNormalization,HighNormalization]','poly1');
CorrectedTemperatures=Temperatures.Temperature./NormalizationFit(1:11);
CorrectedTemperatures=[CorrectedTemperatures(1:6);CorrectedTemperatures(6);CorrectedTemperatures(7:end)];
plot((1:12)',CorrectedTemperatures,'.')


figure(333)

plot(CorrectedTemperatures(1:11),Hc2sorted,'.')
title('{Hc_2} Vs Temperature')
ylabel('{Hc_2} (T)')
xlabel('Temperature (k)')