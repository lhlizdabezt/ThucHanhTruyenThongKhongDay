clc; clear; close all;
% Generate Rician fading samples and compare simulated PDFs with theory.
 
Ntry = 10^6;
sigma2 = 1/2;  
s2 = 2;
omega_p = 2*sigma2;


hRayI = sqrt(sigma2)*randn(1,Ntry);
hRayQ = sqrt(sigma2)*randn(1,Ntry);
 

hLosI = sqrt(s2);
hLosQ = 0;

hI = hRayI + hLosI;
hQ = hRayQ + hLosQ;


abs_h = sqrt(hI.^2 + hQ.^2);
 

abs_h_bp = hI.^2 + hQ.^2;
 

[fhI,xI] = ksdensity(hI);
[fhQ,xQ] = ksdensity(hQ);
[fabs_h,x_abs] = ksdensity(abs_h);
[fabs_h_bp,x_sq] = ksdensity(abs_h_bp);
 

K = s2/omega_p; 
omega_r = s2 + omega_p;

fhIL = 1/(sqrt(2*pi*sigma2)) * exp(-(xI-hLosI).^2/(2*sigma2));
fhQL = 1/(sqrt(2*pi*sigma2)) * exp(-(xQ-hLosQ).^2/(2*sigma2));
fabs_hL = 2*x_abs*(K+1)/omega_r .* exp(-K - (K+1)*x_abs.^2/omega_r) .* ...
                  besseli(0,2*x_abs*sqrt(K*(K+1)/omega_r));
fabs_h_bpL = (K+1)/omega_r * exp(-K-(K+1)*x_sq/omega_r) .* ...
                  besseli(0,2*sqrt(K*(K+1)*x_sq/omega_r));
 

figure(1)
plot(xI,fhI,'ko','linewidth',1.4); hold on;
plot(xI,fhIL,'r-','linewidth',1.4); 
xlabel('h_I'); ylabel('f(h_I)');
legend('Simulation','Theory')
 
figure(2)
plot(xQ,fhQ,'ko','linewidth',1.4); hold on;
plot(xQ,fhQL,'b-','linewidth',1.4); 
xlabel('h_Q'); ylabel('f(h_Q)');
legend('Simulation','Theory')
 
figure(3)
plot(x_abs,fabs_h,'ko','linewidth',1.4); hold on;
plot(x_abs,fabs_hL,'g-','linewidth',1.4); 
xlabel('|h|'); ylabel('f(|h|)');
legend('Simulation','Theory')
 
figure(4)
plot(x_sq,fabs_h_bp,'ko','linewidth',1.4); hold on;
plot(x_sq,fabs_h_bpL,'m-','linewidth',1.4); 
xlabel('|h|^2'); ylabel('f(|h|^2)');
legend('Simulation','Theory')
