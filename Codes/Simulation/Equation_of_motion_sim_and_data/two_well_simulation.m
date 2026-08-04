% Define constants
etha_0 = 9.3e-15; % Example value, replace with actual constant
E_b = 1.442e-5; % Example value, replace with actual constant
r_0 = 12e-9; % Example value, replace with actual constant
Correlation_length = r_0; % Example value, replace with actual constant
Omega = 1; % Example value, replace with actual constant

% Define the time span and initial condition
tspan = [0 4*pi]; % Example time span, replace with actual range
r0 = r_0; % Initial condition for r

% Define symbolic variables
syms r_sym b_sym c_sym d_sym

% Define term1 symbolically
term_sym = -b_sym * ((1 + ((r_sym - c_sym)^2 / d_sym^2))^(-1)+(1 + ((r_sym + c_sym)^2 / d_sym^2))^(-1));

% Substitute the values for b_sym, c_sym, and d_sym
term_sub = subs(term_sym, [b_sym, c_sym, d_sym], [E_b, r_0, Correlation_length]);

% Create a vector of r values
r_values = -50e-9:0.1e-9:50e-9;

% Evaluate the term for each r value
term_values = double(subs(term_sub, r_sym, r_values));

% % Plot the term
% figure;
% plot(r_values, term_values);title('Term plot');
% xlabel('r');
% ylabel('Potential');

% Take the derivative of term_sym symbolically
derivative_term_sym = diff(term_sym, r_sym);

% Substitute the values for b_sym, c_sym, and d_sym
derivative_term_sub = subs(derivative_term_sym, [b_sym, c_sym, d_sym], [E_b, r_0, Correlation_length]);

% Evaluate the derivative for each r value
derivative_term_values = double(subs(derivative_term_sub, r_sym, r_values));

% % Plot the derivative
% figure
% plot(r_values, derivative_term_values);
% title('Derivative of Term plot');
% xlabel('r');
% ylabel('dTerm/dr');

% Define the parameters
a = etha_0;
b = E_b;
c = r_0;
d = Correlation_length;
g = Omega;
f = 1e-14;

% Define the function handle for derivative_term1
derivative_term1_func = @(r, b, c, d) double(subs(derivative_term_sub, [r_sym, b_sym, c_sym, d_sym], [r, b, c, d]));

% Test with small and large values of f
f_values = [4e-15 40e-15 1]; % Small and large values of f

for i = 1:length(f_values)
    f = f_values(i);
    
    % Solve the differential equation
    [t, r] = ode45(@(t, r) drdt(t, r, a, b, c, d, g, f, derivative_term1_func), tspan, r0+f);
    

    % Plot the solution r(t) as a function of t
    figure;
    plot(t, r);
%     hold on
%     plot(t,f*cos(g*t),'--','Color','r')
    title(['Solution r(t) as a function of t, for f=', num2str(f)]);
    xlabel('t');
    ylabel('r');
    
    % Plot the solution r(t) as a function of f*cos(g*t)
    figure;
    plot(f*sin(g*t)+pi/2, r);
%     hold on
%     plot(f*cos(g*t),f*cos(g*t),'--','Color','r')
    title(['Solution r(t) as a function of f*cos(g*t), for f = ', num2str(f)]);
    xlabel('f*cos(g*t)');
    ylabel('r');
end

% Function to calculate dr/dt
function drdt = drdt(t, r, a, b, c, d, g, f, derivative_term1_func)
    derivative_term1 = derivative_term1_func(r, b, c, d);
    drdt = (f * cos(g * t) - (derivative_term1 )) / a;
end
