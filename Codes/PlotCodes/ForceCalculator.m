%% Energy Calculation
function [Fac,Iac]=ForceCalculator(Vrms,Resistor,DistanceFromBridgeCenter,Ac)
%% [Work,Fac]=EnergyCalc(Vrms(V),Resistor(ohm),DistanceFromBridgeCenter(m))
    BridgeWidth=10e-6; %m scale
    NbThickness=0.05e-6; %m scale
    if Ac==1
        Vpeak2peak=Vrms*sqrt(2);
    else
        Vpeak2peak=Vrms;
    end
    Iac=Vpeak2peak/Resistor; %Amp
    Jac=Iac/(pi*sqrt((BridgeWidth/2)^2-DistanceFromBridgeCenter^2)); %Amp/m
    phi_0=2.07e-15; % Wb
    Fac=phi_0*Jac; %N
end