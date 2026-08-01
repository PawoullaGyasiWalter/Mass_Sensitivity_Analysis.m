clear all
clc
close all

% System fixed parameters
m = 1;             % Mass (kg)
c = 2;             % Damping coefficient (Ns/m)

% Different spring constant values
spring = [4 8 16 32]; % spring constant(k) N/m

% Time range
t = 0:0.01:10;

figure
hold on

% Loop through each spring constant
for i = 1:length(spring)

    k = spring(i);

    % Transfer function
    numerator = 1;
    denominator = [m c k];

    system = tf(numerator, denominator); % ft= transfer function

    % Step response
    [x,t] = step(system,t);

    % Plot response
    plot(t,x,'LineWidth',2)

end
% Graph information
title('Effect of Spring Constant Variation on Transient Displacement Response')

xlabel('Time (seconds)')
ylabel('Displacement (m)')

legend('k = 4 N/m','k = 8 N/m','k = 16 N/m','k = 32 N/m', "Location","best")

grid on
hold off