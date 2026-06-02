clc; clear; close all;
% Simulate BPSK BER over a slow flat Rayleigh fading channel.

Ntry = 10^5;
sigma_h = 1;
sigma_n = 0.01;
SNRdB = 0:2.5:30; SNR = 10.^(SNRdB/10);
P = SNR*sigma_n;
d = 1.5;
alpha = 2;

BER_simul = zeros(1,length(SNRdB));
BER_theo = zeros(1,length(SNRdB));
BER_AWGN = zeros(1,length(SNRdB));

for i=1:length(SNRdB)
    

    SymData = zeros(1, Ntry);
    BitData = randsrc(1,Ntry,[0 1]);
    index0 = find(BitData == 0);
    SymData(index0) = -1;
    index1 = find(BitData == 1);
    SymData(index1) = 1;


    h = sqrt(sigma_h/2)*(randn(1,Ntry) + 1i*randn(1,Ntry));


    n = sqrt(sigma_n/2)*(randn(1,Ntry) + 1i*randn(1,Ntry));


    y = sqrt(P(i)*d^-alpha)*h.*SymData + n;


    z = y./(sqrt(P(i)*d^-alpha)*h);
    Rez = real(z);

    BitDemod = zeros(1,Ntry);
    index0 = find(Rez < 0);
    BitDemod(index0) = 0;
    index1 = find(Rez >= 0);
    BitDemod(index1) = 1;
    

    [num, rate] = biterr(BitData,BitDemod);
    BER_simul(i) = rate;


    gama_av = P(i)*d^(-alpha)*sigma_h/sigma_n;
    BER_theo(i) = (1/2) * (1 - sqrt(gama_av/(1+gama_av)));
    
    a = P(i) *d^-alpha /sigma_n;
    BER_AWGN(i) = qfunc(sqrt(2 *a));
    
end

BER_simul
BER_theo
BER_AWGN

figure(1)
semilogy(SNRdB,BER_theo,'b-','linewidth',1.6); hold on;
semilogy(SNRdB,BER_simul,'kd','linewidth',1.6);
semilogy(SNRdB(1,1:7),BER_AWGN(1,1:7),'r--','linewidth',1.6); grid on;
xlabel('SNR (dB)'); ylabel('BER');
legend('Theory Rayleigh','Simulation Rayleigh','Theory AWGN')








