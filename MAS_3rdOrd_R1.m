%% System
dt    = 0.001;     % time step
t     = 20;        % simulation time
s     = 0:dt:t;    % time array  
% L = [0 0 0 0;      % laplacian matrix
%      -1 1 0 0;                                 
%      0 -1 1 0;                                 
%      0 0 -1 1];    
L = [1 -1 0 0;      % laplacian matrix
     -1 2 -1 0;                                 
     0 -1 2 -1;                                 
     0 0 -1 1];
g0 = 1; g1 = 2; g2 = 3;
Io = eye(4);
O = zeros(4);
G = [O      Io       O;  %Gamma matrix
     O      O       Io;
     -g0*L -g1*L -g2*L];

q = zeros(size(G,1),length(s));                     % system states
q(:,1) = [1; -2; 2; 0.5; 0; 0; 0; 0; 2; 1; -3; 4];     % initial conditions
error = zeros(size(G,1),length(s));                 % errors array


%% Solver and control
for i = 1 : length(s)
    q(:,i+1) = q(:,i) + dt*(G*q(:,i));
end
%% Plots
figure(1)
grid on; hold on;
plot(s,q(1:4,1:end-1),'LineWidth',1.2)
xlabel({'time'}, 'interpreter', 'latex', 'fontsize', 14)
ylabel({'$x$'}, 'interpreter', 'latex', 'fontsize', 14)
legend({'$x_{1}$','$x_{2}$','$x_{3}$','$x_{4}$'}, 'interpreter',...
    'latex', 'location', 'best', 'fontsize', 14,'Location','northeast');
p = get(gca, 'Position');
h = axes('Parent', gcf, 'Position', [p(1)+.06 p(2)+.45 p(3)-.5 p(4)-.5]);
plot(h, s, q(1:4,1:end-1),'LineWidth',1.2);
set(h, 'Xlim', [0 3], 'Ylim', [-3 5]);
xa = [0.3,0.15];
ya = [0.6,0.25];
annotation('arrow',xa,ya);

figure(2)
grid on; hold on;
plot(s,q(5:8,1:end-1),'LineWidth',1.2)
xlabel({'time'}, 'interpreter', 'latex', 'fontsize', 14)
ylabel({'$\dot{x}$'}, 'interpreter', 'latex', 'fontsize', 14)
legend({'$\dot{x}_{1}$','$\dot{x}_{2}$','$\dot{x}_{3}$','$\dot{x}_{4}$'},...
    'interpreter', 'latex', 'location', 'best', 'fontsize', 14);

figure(3)
grid on; hold on;
plot(s,q(9:12,1:end-1),'LineWidth',1.2)
xlabel({'time'}, 'interpreter', 'latex', 'fontsize', 14)
ylabel({'$\ddot{x}$'}, 'interpreter', 'latex', 'fontsize', 14)
legend({'$\ddot{x}_{1}$','$\ddot{x}_{2}$','$\ddot{x}_{3}$','$\ddot{x}_{4}$'},...
    'interpreter', 'latex', 'location', 'best', 'fontsize', 14);


