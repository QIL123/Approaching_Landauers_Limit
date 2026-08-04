% Define constants
E_b = 1.442e-21; % Example value, replace with actual constant
r_0 = -20e-9; % Example value, replace with actual constant
Correlation_length = r_0; % Example value, replace with actual constant
Omega = 1; % Example value, replace with actual constant

% Define the time span and initial condition
tspan = [0 4*pi]; % Example time span, replace with actual range
r0 = r_0; % Initial condition for r

% Define symbolic variables
syms r_sym b_sym c_sym d_sym

% Define term1 symbolically
term_sym = -b_sym * ((1 + ((r_sym - c_sym)^2 / d_sym^2))^(-1) + (1 + ((r_sym + c_sym)^2 / d_sym^2))^(-1));

% Substitute the values for b_sym, c_sym, and d_sym
term_sub = subs(term_sym, [b_sym, c_sym, d_sym], [E_b, r_0, Correlation_length]);

% Define the function handle for term_sym
term_func = matlabFunction(term_sub, 'Vars', r_sym);

% Test with small and large values of f
f_values = [5, 50]*1e-15; % Small and large values of f

for i = 1:length(f_values)
    f = f_values(i);
    
    % Solve the differential equation
    [t, r] = ode45(@(t, r) drdt(t, r, E_b, r_0, Correlation_length, Omega, f), tspan, r0);
    
    % Plot the solution r(t) as a function of t
    figure;
    plot(t, r);
%     hold on;
%     plot(t, f*cos(Omega*t), '--', 'Color', 'r');
    title(['Solution r(t) for f = ', num2str(f)]);
    xlabel('t');
    ylabel('r');
    
    % Plot the solution r(t) as a function of f*cos(Omega*t)
    figure;
    plot(f*cos(Omega*t), r);
%     hold on;
%     plot(f*cos(Omega*t), f*cos(Omega*t), '--', 'Color', 'r');
    title(['Solution r(t) as a function of f*cos(Omega*t) for f = ', num2str(f)]);
    xlabel('f*cos(Omega*t)');
    ylabel('r');
    
    % Calculate the integral of f*cos(Omega*t) with respect to r
    integral_term = cumtrapz(t, f*cos(Omega*t));
    
    % Plot term_sym + integral(f*cos(Omega*t) dr) as a function of r
    figure;
    plot(r, term_func(r) + integral_term);
    title(['term\_sym + integral(f*cos(Omega*t) dr) as a function of r for f = ', num2str(f)]);
    xlabel('r');
    ylabel('term\_sym + integral(f*cos(Omega*t) dr)');
end

% Function to calculate dr/dt
function drdt = drdt(t, r, E_b, r_0, Correlation_length, Omega, f)
    % Define symbolic variables
    syms r_sym b_sym c_sym d_sym
    
    % Define term1 symbolically
    term_sym = -b_sym * ((1 + ((r_sym - c_sym)^2 / d_sym^2))^(-1) + (1 + ((r_sym + c_sym)^2 / d_sym^2))^(-1));
    
    % Substitute the values for b_sym, c_sym, and d_sym
    term_sub = subs(term_sym, [b_sym, c_sym, d_sym], [E_b, r_0, Correlation_length]);
    
    % Define the function handle for term_sym
    term_func = matlabFunction(term_sub, 'Vars', r_sym);
    
    % Calculate the force
    force = term_func(r);
    
    % Calculate dr/dt
    drdt = f * cos(Omega * t) - force;
end