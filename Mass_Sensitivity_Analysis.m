clear all
clc
close all

% System fixed parameters
k = 16;        % Spring constant (N/m)
c = 2;         % Damping coefficient (Ns/m)

% Different mass values
mass = [0.5 1 2 4]; % kg

% Time for response
t = 0:0.01:10;

figure
hold on

% Loop through each mass value
for i = 1:length(mass)

    m = mass(i);

% Transfer function representing the system
numerator = [1];
denominator = [m c k];

system = tf(numerator, denominator); % tf=transfer function

% Step response
[x,t] = step(system,t);

 % Plot graph
 plot(t,x,'LineWidth',2)

end

% Graph details
title('Effect of Mass on System Response')
xlabel('Time (seconds)')
ylabel('Displacement (m)')

legend('Mass = 0.5 kg','Mass = 1 kg','Mass = 2 kg','Mass = 4 kg')

grid on
hold off