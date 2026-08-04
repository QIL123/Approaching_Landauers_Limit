etha_0 = 9.3e-15; % Viscous damping constant
E_b = 1.442e-21; % Energy barrier
r_0 = 20e-9; % Distance between wells
Correlation_length = r_0; % Correlation length
Omega = 1; % Driving frequency
epsilon_0=0.5e-22; % upper bound 5e-22, 

% Time span
tspan = [0 pi]; 

% Initial condition
r0 = 20e-9; % Start near one of the minima, slightly perturbed

% Define symbolic variables
syms t
E_0=epsilon_0*cos(Omega*t);

% Define the potential (double Lorentzian)
r=linspace(-50e-9,50e-9,1000)

syms E_b1 E_b2
term_sym = -E_b1.*(1 + ((r - r_0).^2 ./ Correlation_length^2)).^(-1)-E_b2.*(1 + ((r + r_0).^2 ./ Correlation_length^2)).^(-1);

t_valuse=linspace(0,pi/2,11);

energy_pontial=zeros(length(t_valuse),length(r))
r_min=zeros(length(t_valuse),2);    
energy_pontial_min=zeros(length(t_valuse),2);

for i=1:length(t_valuse)
    energy_pontial(i,:)=double(subs(term_sym,[E_b1,E_b2],[E_b+double(subs(E_0,t_valuse(i))),E_b-double(subs(E_0,t_valuse(i)))]));
    nmax=islocalmax(energy_pontial(i,:));
    nmin=find(islocalmin(energy_pontial(i,:)));
    energy_pontial_max(i)=energy_pontial(i,nmax);
    r_max(i)=r(nmax);
    for j=1:length(nmin)
        energy_pontial_min(i,j)=energy_pontial(i,nmin(j));
        r_min(i,j)=r(nmin(j));
    end
end
% computing the epsilon bouderies
epsilon=energy_pontial_max-energy_pontial_min(:,2)';
epsilon_tag=energy_pontial_max-energy_pontial_min(:,1)';

figure
for i=1:length(t_valuse)
    plot(r,energy_pontial(i,:))
    hold on
    plot(r_max,energy_pontial_max,'o')
    for j=1:length(nmin)
        plot(r_min(:,j),energy_pontial_min(:,j),'*')
    end
end