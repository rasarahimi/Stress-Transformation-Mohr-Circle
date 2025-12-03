%% inputs
% all the values are in MPa
sx = -12;
sy = 0;
txy = -6;
theta = 0:0.01:180; % this is for plotting
   
%% calculations
sxn = (sx + sy)/2 + (sx - sy)/2*cos(2*theta*pi/180) + txy*sin(2*theta*pi/180); % converting angle unit to degree
syn = (sx + sy)/2 - (sx - sy)/2*cos(2*theta*pi/180) - txy*sin(2*theta*pi/180);
tn = -(sx - sy)/2*sin(2*theta*pi/180) + txy*cos(2*theta*pi/180);
%%
C = (sx + sy)/2;    % center of mohr circle
R = sqrt(((sx - sy)/2)^2 + txy^2);   % radius of mohr circle
sigma1 = C + R;
sigma2 = C - R;

%% plotting
figure(1)
% sigma_n vs theta(deg)
subplot(2,2,1)
plot(theta, sxn, 'r', 'LineWidth', 1.5);
xlabel('\theta (deg)');
ylabel('\sigma_n');
title('\theta , \sigma_n');
grid on % major gridline
grid minor % minor gridline

% tau vs theta(deg)
subplot(2,2,3)
plot(theta, tn, 'k', 'LineWidth', 1.5);
xlabel('\theta (deg)');
ylabel('\tau');
title('\theta , \tau');
grid on % major gridlines
grid minor % minor gridline

% Mohr circle 
subplot(2,2,2)
hold on
grid on
axis equal   % so the circle really looks like a circle rather than an elipse

% Draw full circle
sig_circ = C + R*cos(theta);
tau_circ = R*sin(theta);
plot(sig_circ, tau_circ, 'b', 'LineWidth', 1.5);

% Axes through origin 
xl = xlim;    % current x-axis limits
yl = ylim;    % current y-axis limits

plot([xl(1) xl(2)], [0 0], 'k-');   % horizontal line tau = 0
plot([0 0], [yl(1) yl(2)], 'k-');   % vertical line sigma = 0

% Mark center C
plot(C, 0, 'ko', 'MarkerFaceColor','k');   % point C

% Mark principal stress points
plot(sigma2, 0, 'ro', 'MarkerFaceColor','r'); 
plot(sigma1, 0, 'ro', 'MarkerFaceColor','r'); 

% Mark the original x-face stress state A 
plot(sx, txy, 'ms', 'MarkerFaceColor','m');    % point A

% Draw radius from C to A and the projection triangle
plot([C sx],[0 txy],'m-','LineWidth',1.2);     % radius R
plot([sx sx],[0 txy],'m--');                   % vertical side of triangle

% Labels 
text(C, 0, '  C','VerticalAlignment','top');
text(sigma1, 0, '  B','VerticalAlignment','bottom');
text(sigma2, 0, '  D','VerticalAlignment','bottom');
text(sx, txy, '  A','VerticalAlignment','bottom');

xlabel('\sigma');
ylabel('\tau');
title(sprintf('Mohr circle (R = %.2f)', R));
grid minor

%% displaying
thetamax = 0.5 * atan2d( 2*txy, sx - sy )+90;
sxn = (sx + sy)/2 + (sx - sy)/2*cos(2*thetamax*pi/180) + txy*sin(2*thetamax*pi/180);
syn = (sx + sy)/2 - (sx - sy)/2*cos(2*thetamax*pi/180) - txy*sin(2*thetamax*pi/180);
tn = -(sx - sy)/2*sin(2*thetamax*pi/180) + txy*cos(2*thetamax*pi/180);
sn_max = (sx + sy)/2 + (sx - sy)/2*cosd(2*thetamax) + txy*sind(2*thetamax);
fprintf('\nPrincipal normal stress value is %4.2f and %4.2f\n',sxn,syn)
fprintf('Principle stresses are in %4.2f degrees rotation \n',thetamax)
