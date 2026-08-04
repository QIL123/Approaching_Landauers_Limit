%% Energy Calculation
function [Work,Fac,Iac]=EnergyCalculator(Vrms,Resistor,DistanceFromBridgeCenter,AmplitudeofOschillationuofPhase)
%% [Work,Fac]=EnergyCalc(Vrms(V),Resistor(ohm),DistanceFromBridgeCenter(m),AmplitudeofOschillationuofPhase(m))
    BridgeWidth=10e-6; %m scale
    NbThickness=0.05e-6; %m scale
    Vpeak2peak=Vrms*sqrt(2); 
    Iac=Vpeak2peak/Resistor; %Amp
    Jac=Iac/(pi*sqrt((BridgeWidth/2)^2-DistanceFromBridgeCenter^2)); %Amp/m
    phi_0=2.07e-15; % Wb
    Fac=phi_0*Jac; %N
    Work=Fac*pi*AmplitudeofOschillationuofPhase;
end