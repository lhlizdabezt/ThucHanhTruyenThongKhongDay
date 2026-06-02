clc; clear; close all;
% Simulate a 2x2 MIMO system without precoding using ZF and MMSE detection.
 

SNRdB = [5:10   12.5: 2.5: 25];   SNR = 10.^(SNRdB/10);
sigma_n = 10^-3;
P = SNR *sigma_n;
sigma_h = 1;
 
d = 2;  alpha = 2;
Mt = 2; Mr = 2;
 
Ntry = 2*10^4;
 
R_noPre_av = zeros(1,length(SNRdB));
BER_noPre_ZF = zeros(1,length(SNRdB));
BER_noPre_MMSE = zeros(1,length(SNRdB));
 
for i = 1:length(SNRdB)
    
    NumErr_ZF = 0;
    NumErr_MMSE = 0;
    Total_R = 0;
    
    for j = 1:Ntry

        SymData = zeros(1, 2);
        BitData = randsrc(1,2,[0 1]);
        index0 = find(BitData == 0);
        SymData(index0) = -1;
        index1 = find(BitData == 1);
        SymData(index1) = 1;
        
        P1 = P(i) / 2;
        P2 = P(i) / 2;
        X = [sqrt(P1) *SymData(1)   sqrt(P2) *SymData(2)].';
        

        H = sqrt(sigma_h/2) *(randn(2,2) + 1i*randn(2,2));
        

        N = sqrt(sigma_n/2) *(randn(2,1) + 1i*randn(2,1));
        

        Y = sqrt(d^-alpha) *H *X + N;
        Yn = Y /sqrt(P(i) *d^-alpha /2);
        
        

        Xn_ZF = (H' *H)^-1 *H' *Yn;
        Rez = [real(Xn_ZF(1))  real(Xn_ZF(2))];
        
        BitDemod = zeros(1,2);
        index0 = find(Rez < 0);
        BitDemod(index0) = 0;
        index1 = find(Rez >= 0);
        BitDemod(index1) = 1;
        

        [num, rate] = biterr(BitData,BitDemod);
        NumErr_ZF = NumErr_ZF + num;
        
        

        Xn_MMSE = (H' *H + 2 *sigma_n / (P(i) *d^-alpha) *eye(2))^-1 *H' *Yn;
        Rez = [real(Xn_MMSE(1))  real(Xn_MMSE(2))];
        
        BitDemod = zeros(1,2);
        index0 = find(Rez < 0);
        BitDemod(index0) = 0;
        index1 = find(Rez >= 0);
        BitDemod(index1) = 1;
        

        [num, rate] = biterr(BitData,BitDemod);
        NumErr_MMSE = NumErr_MMSE + num;
        
        R = log2(det(eye(Mr) + P(i) *d^-alpha / (2 *sigma_n) *H *H'));
        Total_R = Total_R + real(R);
    end
    R_noPre_av(i) = Total_R /Ntry;
    BER_noPre_ZF(i) = NumErr_ZF /(2*Ntry);
    BER_noPre_MMSE(i) = NumErr_MMSE /(2*Ntry);
    
end
BER_noPre_ZF 
BER_noPre_MMSE
R_noPre_av

BER_ZF_Check = [0.2336,0.2130,0.1906,0.1699,0.1460,0.1270,0.0869, ...
                 0.0536,0.0294,0.0186,0.0110,0.0061];
BER_MMSE_Check = [0.1636,0.1463,0.1267,0.1084,0.0932,0.0772,0.0500,...
                  0.0291,0.0176,0.0097,0.0060,0.0034];
R_noPre_av_Check = [1.4381,1.6826,1.9486,2.2506,2.5638,2.9212,3.9011,...
                    5.0605,6.3194,7.6861,9.1522,10.6632];

 
figure(1)
semilogy(SNRdB,BER_noPre_ZF,'r-','linewidth',1.4,'markersize',7);
hold on;
semilogy(SNRdB,BER_noPre_MMSE,'b--','linewidth',1.4);
semilogy(SNRdB,BER_ZF_Check,'ko','linewidth',1.4,'markersize',7);
semilogy(SNRdB,BER_MMSE_Check,'ko','linewidth',1.4);
xlabel('SNR (dB)'); ylabel('BER');
legend('ZF','MMSE');

figure(2)
plot(SNRdB,R_noPre_av,'b--','linewidth',1.4); hold on;
plot(SNRdB,R_noPre_av_Check,'ko','linewidth',1.5,'markersize',5);
xlabel('SNR (dB)'); ylabel('Average Capacity');
legend('Without CSI');
