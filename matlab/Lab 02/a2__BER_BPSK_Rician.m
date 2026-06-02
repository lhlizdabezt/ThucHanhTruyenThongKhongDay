clc; clear; close all;
% Compare BPSK BER over Rician fading for several line-of-sight powers.
Ntry = 6*10^5;
sigma_h = 1;
omega_p = sigma_h;
sigma_n = 0.01;
SNRdB = 0:2.5:25; SNR = 10.^(SNRdB/10);
P = SNR*sigma_n;
d = 1.5;
alpha = 2;

s2 = 0;
[BER_Rician0, BER_Ray] = BER_BPSK_Rician(SNRdB, Ntry, sigma_h, s2, sigma_n, P, d, alpha);

s2 = 1;
[BER_Rician1, BER_Ray] = BER_BPSK_Rician(SNRdB, Ntry, sigma_h, s2, sigma_n, P, d, alpha);

s2 = 2;
[BER_Rician2, BER_Ray] = BER_BPSK_Rician(SNRdB, Ntry, sigma_h, s2, sigma_n, P, d, alpha);

s2 = 4;
[BER_Rician4, BER_Ray] = BER_BPSK_Rician(SNRdB, Ntry, sigma_h, s2, sigma_n, P, d, alpha);

figure(1)
semilogy(SNRdB,BER_Rician0,'ko','linewidth',1.6);
hold on;
semilogy(SNRdB,BER_Rician1,'b-','linewidth',1.6);
semilogy(SNRdB,BER_Rician2,'g-','linewidth',1.6);
semilogy(SNRdB,BER_Rician4,'c-','linewidth',1.6);
semilogy(SNRdB,BER_Ray,'r--','linewidth',1.6);
grid on;
xlabel('SNR (dB)'); ylabel('BER');
legend('Rician s_2=0','Rician s_2=1',...
'Rician s_2=2', 'Rician s_2=4','Theory Rayleigh')
