% MATLAB script to plot a sine wave
% Generate x values from 0 to 4π
x = linspace(0, 4*pi, 1000);

% Calculate y values as sine of x
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);

% Add labels and title
xlabel('x (radians)');
ylabel('sin(x)');
title('Sine Wave');

% Add grid for better visualization
grid on;

% Set axis limits
xlim([0, 4*pi]);

% Display the plot
disp('Sine wave plot created successfully!');