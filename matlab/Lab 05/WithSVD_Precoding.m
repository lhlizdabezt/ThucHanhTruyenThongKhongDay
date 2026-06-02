clc; clear; close all;
% Simulate a 2x2 MIMO system with SVD precoding and power allocation.
 

SNRdB = [5:10   12.5: 2.5: 25];   SNR = 10.^(SNRdB/10);
sigma_n = 10^-3;
P = SNR*sigma_n;
sigma_h = 1;
 
d = 2; alpha = 2;
 
Ntry = 2*10^4;
 
R_SVD_av = zeros(1,length(SNRdB));
BER_SVD = zeros(1,length(SNRdB));
for i = 1:length(SNRdB)
    
    Total_R = 0;
    NumErr = 0;
    for j = 1:Ntry
        

        H = sqrt(sigma_h / 2) * randn(2, 2) + 1i * sqrt(sigma_h / 2) * randn(2, 2);
        [U, S, V] = svd(H);
        a = S(1, 1);
        b = S(2, 2);
        
        A = d^-alpha * a^2 / sigma_n;
        B = d^-alpha * b^2 / sigma_n;
        
        P1_opt = min((A - B + A *B *P(i)) / (2 *A *B)  ,  P(i));
        P2_opt = P(i) - P1_opt;
        

        SymData = zeros(1, 2);
        BitData = randsrc(1,2,[0 1]);
        index0 = find(BitData == 0);
        SymData(index0) = -1;
        index1 = find(BitData == 1);
        SymData(index1) = 1;
        SymData;
        
        P1 = P1_opt;
        P2 = P2_opt;
        X = [sqrt(P1) *SymData(1)   sqrt(P2) *SymData(2)].';
        Xt = V * X;
        

        N = sqrt(sigma_n /2) * randn(2, 1) + 1i * sqrt(sigma_n /2) * randn(2, 1);
        

        Y = sqrt(d^-alpha) * H * Xt  + N;
        

        Yn = U' * Y;
        x1_n = Yn(1) / (sqrt(P1 * d^-alpha) * a);
        x2_n = Yn(2) / (sqrt(P2 * d^-alpha) * b);
        
        Rez = [real(x1_n)   real(x2_n)];
        
        BitDemod = zeros(1,2);
        index0 = find(Rez < 0);
        BitDemod(index0) = 0;
        index1 = find(Rez >= 0);
        BitDemod(index1) = 1;
        

        [num, rate] = biterr(BitData,BitDemod);
        NumErr = NumErr + num;
        

        R = log2(1 + P1 *d^-alpha *a^2 / sigma_n) + log2(1 + P2 *d^-alpha *b^2 /sigma_n);
        Total_R = Total_R + R;
    end
    
    R_SVD_av(i) = Total_R / Ntry;
    BER_SVD(i) = NumErr / (2 * Ntry); 
end

R_SVD_av
BER_SVD

BER_ZF_Check = [0.2336,0.2130,0.1906,0.1699,0.1460,0.1270,0.0869, ...
                 0.0536,0.0294,0.0186,0.0110,0.0061];
BER_MMSE_Check = [0.1636,0.1463,0.1267,0.1084,0.0932,0.0772,0.0500,...
                  0.0291,0.0176,0.0097,0.0060,0.0034];      
BER_SVD_Check = [0.2455,0.2274,0.2181,0.2034,0.1873,0.1701,...
                 0.1261,0.0876,0.0570,0.0339,0.0212,0.0123]; 
R_SVD_av_Check = [1.8254,2.0746,2.3421,2.6334,2.9330,3.2572,...
                  4.1873,5.2468,6.4540,7.7672,9.1843,10.6860];
R_noPre_av_Check = [1.4381,1.6826,1.9486,2.2506,2.5638,2.9212,3.9011,...
                    5.0605,6.3194,7.6861,9.1522,10.6632];
            
figure(1)
semilogy(SNRdB,BER_ZF_Check,'r-','linewidth',1.4);
hold on;
semilogy(SNRdB,BER_MMSE_Check,'b--','linewidth',1.4);
semilogy(SNRdB,BER_SVD,'g-.','linewidth',1.4); hold on;
semilogy(SNRdB,BER_SVD_Check,'ko','linewidth',1.4,'markersize',5);
xlabel('SNR (dB)'); ylabel('BER');
legend('ZF','MMSE','SVD');
 
figure(2)
plot(SNRdB,R_SVD_av,'r--','linewidth',1.8,'markersize',7); 
hold on;
plot(SNRdB,R_noPre_av_Check,'b-','linewidth',1.8,'markersize',7);
plot(SNRdB,R_SVD_av_Check,'ko','linewidth',1.5,'markersize',5);
xlabel('SNR (dB)'); ylabel('Average Capacity');
legend('SVD Precoding','Without CSI');
