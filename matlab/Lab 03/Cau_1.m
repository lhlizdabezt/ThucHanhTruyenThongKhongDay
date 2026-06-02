clc; clear; close all;
% Run the assigned wireless-communications simulation for this lab question.
 

h = [0.8+1i*0.2 0.3-1i*0.15 -0.005+1i*0.01];
L = length(h);

sigma_n = 10^-2;


[h_es] = a0_LMS(sigma_n, h, L);


figure(1);
subplot(2,1,1)
stem(real(h),'r-','linewidth',1.6); hold on;
plot(real(h_es),'b*','linewidth',1.3,'markersize',10);
xlabel('Sample'); ylabel('Value');
legend('Reference','Estimate');
title('Real');
axis([0.8 3.2 -0.2 1])
 
subplot(2,1,2)
stem(imag(h),'r-','linewidth',1.6); hold on;
plot(imag(h_es),'b*','linewidth',1.3,'markersize',10);
xlabel('Sample'); ylabel('Value');
legend('Reference','Estimate');
title('Imaginary');
axis([0.8 3.2 -0.2 0.3])



