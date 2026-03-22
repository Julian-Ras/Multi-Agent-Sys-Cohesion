%% System
A     = [0 1 0 0; 0 0 0 0; 0 0 0 1; 0 0 0 0];       % model
B     = [0 0; 1 0; 0 0; 0 1];                       % ----
Ka    = 2; Kv  = 1; Kp  = 1;                        % control gains
dt    = 0.001;                                      % time step
t     = 20;                                         % simulation time
s     = 0:dt:t;                                     % time array
q1 = zeros(size(A,1),length(s));                     % system states
q2 = zeros(size(A,1),length(s));                     % system states
q3 = zeros(size(A,1),length(s));                     % system states
q4 = zeros(size(A,1),length(s));                     % system states
q1(:,1) = [1; 0; 0; 0];                            % initial conditions
q2(:,1) = [0; 0; 1; 0];                            % initial conditions
q3(:,1) = [-1; 0; 0; 0];                            % initial conditions
q4(:,1) = [0; 0; -1; 0];                            % initial conditions


u1 = zeros(2,length(s));                             % control inputs
u2 = zeros(2,length(s));                             % control inputs
u3 = zeros(2,length(s));                             % control inputs
u4 = zeros(2,length(s));                             % control inputs


ref = zeros(6,length(s));                   % reference params
delta = pi/2;
a = 1;
b = 2;

%% Main loop
for i = 1 : length(s)
    ref(:,i)=Reference(delta,a,b,s(i));
    [u1(:,i)] = inputControl(q1(:,i),ref(:,i),Ka,Kv,Kp);
    [u2(:,i)] = inputControl(q2(:,i),ref(:,i),Ka,Kv,Kp);
    [u3(:,i)] = inputControl(q3(:,i),ref(:,i),Ka,Kv,Kp);
    [u4(:,i)] = inputControl(q4(:,i),ref(:,i),Ka,Kv,Kp);
    q1(:,i+1) = q1(:,i) + dt*(A*q1(:,i) + B*u1(:,i));
    q2(:,i+1) = q2(:,i) + dt*(A*q2(:,i) + B*u2(:,i));
    q3(:,i+1) = q3(:,i) + dt*(A*q3(:,i) + B*u3(:,i));
    q4(:,i+1) = q4(:,i) + dt*(A*q4(:,i) + B*u4(:,i));
end

figure(6)
grid on; hold on;
plot(q1(1,:),q1(3,:))
plot(q2(1,:),q2(3,:))
plot(q3(1,:),q3(3,:))
plot(q4(1,:),q4(3,:))
xlabel({'x'}, 'interpreter', 'latex', 'fontsize', 14)
ylabel({'y'}, 'interpreter', 'latex', 'fontsize', 14)
plot(ref(1,:),ref(4,:))

%% functions
function [r]= Reference(delta,a,b,s)
    r = [sin(a*(s) + delta); a*cos(a*(s) + delta); -a^2*sin(a*(s) +...
        delta); sin(b*(s)); b*cos(b*(s)); -b^2*sin(b*(s))];
end

function [u]=inputControl(q,ref,Ka,Kv,Kp)
    error1 = q(1) - ref(1);
    error2 = q(2) - ref(2);
    error3 = q(3) - ref(4);
    error4 = q(4) - ref(5);
    ux = ref(3)-Ka*(Kv*error2 + Kp*error1); 
    uy = ref(6)-Ka*(Kv*error4 + Kp*error3); 
    u=[ux;uy];
end


