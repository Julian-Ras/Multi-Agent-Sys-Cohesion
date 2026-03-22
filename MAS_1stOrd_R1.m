%% System
dt    = 0.001;                                      % time step
t     = 20;                                         % simulation time
s     = 0:dt:t;                                     % time array
L = [2 -1 0 0 0 -1;                                 % laplacian matrix
     -1 2 -1 0 0 0;                                 %.
     0 -1 2 -1 0 0;                                 %.
     0 0 -1 2 -1 0;                                 %.
     0 0 0 -1 2 -1;                                 %.
     -1 0 0 0 -1 2];                                %.                              

q = zeros(size(L,1),length(s));                     % system states
q(:,1) = [1; 2; -0.5; 4; 3; -4];                    % initial conditions
error = zeros(size(L,1),length(s));                 % errors array


%% Solver and control
for i = 1 : length(s)
    q(:,i+1) = q(:,i) - dt*(L*q(:,i));
    error(:,i) = - dt*(L*q(:,i));
end
%% Plots
figure(1)
grid on; hold on;
plot(s,q(:,1:end-1),'LineWidth',1.2)
xlabel({'time'}, 'interpreter', 'latex', 'fontsize', 14)
ylabel({'x'}, 'interpreter', 'latex', 'fontsize', 14)
legend({'$x_{1}$','$x_{2}$','$x_{3}$','$x_{4}$','$x_{5}$','$x_{6}$'},...
    'interpreter', 'latex', 'location', 'best', 'fontsize', 14);

figure(2)
grid on; hold on;
plot(s,error(:,:),'LineWidth',1.2)
xlabel({'time'}, 'interpreter', 'latex', 'fontsize', 14)
ylabel({'Errores'}, 'interpreter', 'latex', 'fontsize', 14)
legend({'$e_{1}$','$e_{2}$','$e_{3}$','$e_{4}$','$e_{5}$','$e_{6}$'},...
    'interpreter', 'latex', 'location', 'best', 'fontsize', 14);

