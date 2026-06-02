clc; clear; close all;
% Simulate standard receive diversity for a 2x2 Rayleigh MIMO link.


SNRdB = [5:10   12.5: 2.5: 25];  SNR = 10.^(SNRdB/10);
sigma_n = 10^-3;
P = SNR*sigma_n;
sigma_h = 1;

d = 2; alpha = 2;

Ntry = 2*10^4;

R_tt_av = zeros(1,length(SNRdB));
BER_tt = zeros(1,length(SNRdB));
R_tt_avLT = zeros(1,length(SNRdB));
BER_ttLT = zeros(1,length(SNRdB));
for i = 1:length(SNRdB)
    
    Total_R = 0;
    NumErr = 0;
    for j = 1:Ntry
        

        SymData = zeros(1, 1);
        BitData = randsrc(1,1,[0 1]);
        index0 = find(BitData == 0);
        SymData(index0) = -1;
        index1 = find(BitData == 1);
        SymData(index1) = 1;
        x = SymData;
        

        n1 = sqrt(sigma_n/2) * (randn(1,1) + 1i *randn(1,1));
        n2 = sqrt(sigma_n/2) * (randn(1,1) + 1i *randn(1,1));
        

        h11 = sqrt(sigma_h/2) * (randn(1,1) + 1i *randn(1,1));
        h12 = sqrt(sigma_h/2) * (randn(1,1) + 1i *randn(1,1));
        h21 = sqrt(sigma_h/2) * (randn(1,1) + 1i *randn(1,1));
        h22 = sqrt(sigma_h/2) * (randn(1,1) + 1i *randn(1,1));
        

        y1 = sqrt(P(i) *d^-alpha /2) *h11 *x + sqrt(P(i) *d^-alpha /2) *h12 *x + n1;
        y2 = sqrt(P(i) *d^-alpha /2) *h21 *x + sqrt(P(i) *d^-alpha /2) *h22 *x + n2;
        y = y1 + y2;
        h = h11 + h12 + h21 + h22;
        

        z = y /(sqrt(P(i) *d^-alpha /2) *h);
        Rez = real(z);
        
        BitDemod = zeros(1,1);
        index0 = find(Rez < 0);
        BitDemod(index0) = 0;
        index1 = find(Rez >= 0);
        BitDemod(index1) = 1;
        

        [num, rate] = biterr(BitData,BitDemod);
        NumErr = NumErr + num;
        

        R = log2(1 + P(i) *d^-alpha * abs(h)^2 /(4 * sigma_n));
        Total_R = Total_R + R;
    end
    
    R_tt_av(i) = Total_R /Ntry;
    BER_tt(i) = NumErr /Ntry; 
    

    a = P(i) *d^-alpha /(4 * sigma_n);
    b = 4 * sigma_h;
    
    BER_ttLT(i) = 1/2 *(1 - sqrt(a*b / (1 + a*b)) );
    
    R_tt_avLT(i) = 1 /log(2)  *exp(1 /(a*b))   *expint(1 /(a*b));
    
end

BER_ttLT
R_tt_avLT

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
semilogy(SNRdB,BER_ZF_Check,'g-','linewidth',1.8);
hold on;
semilogy(SNRdB,BER_MMSE_Check,'r:','linewidth',2);
semilogy(SNRdB,BER_SVD_Check,'c--','linewidth',1.4);
semilogy(SNRdB,BER_ttLT,'b--','linewidth',1.4); hold on;
semilogy(SNRdB,BER_tt,'ko','linewidth',1.4);
xlabel('SNR (dB)'); ylabel('BER');
legend('Spatial Multiplexing - ZF','Spatial Multiplexing - MMSE','Spatial Multiplexing - SVD', ...
       'Standard Diversity', 'Standard Diversity Simulation');

figure(2)
plot(SNRdB,R_noPre_av_Check,'rx','linewidth',1.8);
hold on;
plot(SNRdB,R_SVD_av_Check,'c--','linewidth',1.4);
plot(SNRdB,R_tt_avLT,'b--','linewidth',1.4); hold on;
plot(SNRdB,R_tt_av,'ko','linewidth',1.4);
xlabel('SNR (dB)'); ylabel('Average Capacity');
legend('Without CSI','SVD','Standard Diversity', 'Standard Diversity Simulation');

