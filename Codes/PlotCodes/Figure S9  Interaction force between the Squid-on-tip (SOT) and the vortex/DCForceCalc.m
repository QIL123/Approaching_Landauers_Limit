function [Fac,Iac]=DCForceCalc(Vrms,Resistor,DistanceFromBridgeCenter)
%% [Fac,Iac]=EnergyCalc(Vrms(V),Resistor(ohm),DistanceFromBridgeCenter(m))
    BridgeWidth=10e-6; %m scale
    NbThickness=0.05e-6; %m scale
    Vpeak2peak=Vrms; 
    Iac=Vpeak2peak/Resistor; %Amp
    Jac=Iac/(pi*sqrt((BridgeWidth/2)^2-DistanceFromBridgeCenter^2)); %Amp/m
    phi_0=2.07e-15; % Wb
    Fac=phi_0*Jac; %N
end