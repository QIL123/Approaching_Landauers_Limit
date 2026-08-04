%% Temperature Mesurements

addpath(genpath('C:\Users\Owner\Dropbox\Scripts\4K project\Nb vortex Dissipation'))
Chraterization_Title={'IHeater','VThermometer','Temperature'};
Characterization_Name=General.Add_Time2File('Temperature_Check_Corresponding_to_Heater');
General.File_Make(Characterization_Name,Chraterization_Title);

ITc=0.0322; %Heater Voltage compatible with sample Tc
%VTeamperature=0;
ITeamperature=sqrt(linspace(0,ITc^2,NumberofTemperatures));
KeithleyHeaterNum=3; 
KeithleyThermometerNum=4; 
ThermometrVoltage=[];
Keithley.On(KeithleyThermometerNum)
Keithley.On(KeithleyHeaterNum)

for i=1:length(ITeamperature)
    Keithley.Set_Current(KeithleyHeaterNum,ITeamperature(i))
    pause(1)
    ThermometrVoltage(i)=Keithley.Get(KeithleyThermometerNum) 
end
Keithley.Set_Current(KeithleyHeaterNum,0)

Keithley.Off(KeithleyThermometerNum)
Keithley.Off(KeithleyHeaterNum)

Temperature=General.Volt2Kelvin(ThermometrVoltage)
for i=1:11
    General.Save(Characterization_Name,{ITeamperature(i),ThermometrVoltage(i),Temperature(i)})
end
    
