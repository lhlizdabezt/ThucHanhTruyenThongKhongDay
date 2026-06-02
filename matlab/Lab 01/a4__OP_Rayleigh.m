clc; clear; close all;
% Simulate and compare outage probability for a Rayleigh fading link.
 
sigma_bp = 1/2;
PtDbm = 10;  Pt = 10.^(PtDbm/10)*10^-3;
NDbm = -20; N  = 10.^(NDbm/10)*10^-3;

PminDbm = -20:1:-5;  Pmin = 10.^(PminDbm/10)*10^-3;

d_ch = 2; alpha = 2.5; 


Ntry = 10^6;
OP_simul = zeros(1,length(Pmin));
for i = 1:length(OP_simul)


    hI = sqrt(sigma_bp)*randn(1,Ntry);
    hQ = sqrt(sigma_bp)*randn(1,Ntry);
 

    Pr = Pt * d_ch^-alpha * (hI.^2 + hQ.^2) + N;
    indexLess = find(Pr < Pmin(i));
   
    OP_simul(i) = length(indexLess)/Ntry;
end
OP_simul;
 

a = (Pmin - N)/(Pt * d_ch^-alpha);
OP_theo = 1 - exp(-1/(2*sigma_bp) *a);
 
figure(1)
plot(PminDbm,OP_simul,'ko','linewidth',1.4); 
hold on;
plot(PminDbm,OP_theo,'r-','linewidth',1.4);
xlabel('Pmin (dBm)'); ylabel('OP');
legend('Simulation', 'Theory')
