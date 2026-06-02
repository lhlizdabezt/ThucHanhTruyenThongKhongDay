clc; clear; close all;
% Simulate and compare outage probability for path loss with log-normal shadowing.

f = 900*10^6;
c = 3*10^8;
lamda = c/f;
d0 = 1;

K = 20*log10(lamda/(4*pi*d0));

alpha = 3.9581;
sigmaPsiDb = 9.681;
d = 100; 

Pt = 10; PtDbm = 10*log10(Pt);
Pmin = -110:-100;


Ntry = 10^5;
OP_Monte = zeros(1,length(Pmin));
for i = 1:length(Pmin)
    
    PsiDb = sqrt(sigmaPsiDb)*randn(1,Ntry);
    PrDbm = PtDbm + K - 10*alpha*log10(d/d0) - PsiDb;
    indexLess = find(PrDbm < Pmin(i));
    OP_Monte(i) = length(indexLess)/Ntry;
    
end

OP_Monte;


a = PtDbm + K - 10*alpha*log10(d/d0) - Pmin;
OP_Theo = qfunc(a/sqrt(sigmaPsiDb));


figure(1)
semilogy(Pmin,OP_Theo,'r-','linewidth',1.4); hold on;
semilogy(Pmin,OP_Monte,'ko','linewidth',1.4);
xlabel('Pmin (dBm)'); ylabel('OP');
legend('Theory','Monte Carlo')









