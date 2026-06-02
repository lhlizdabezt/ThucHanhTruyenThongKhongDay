clc; clear; close all;
% Simulate Alamouti diversity for a 2x2 Rayleigh MIMO link.


SNRdB = [5:10   12.5: 2.5: 20];  SNR = 10.^(SNRdB/10);
sigma_n = 10^-3;
P = SNR*sigma_n;
sigma_h = 1;

d = 2; alpha = 2;

Ntry = 6*10^4;

R_Ala_av = zeros(1,length(SNRdB));
BER_Ala = zeros(1,length(SNRdB));
R_Ala_avLT = zeros(1,length(SNRdB));
BER_Ala_LT = zeros(1,length(SNRdB));
for i = 1:length(SNRdB)
    
    Total_R = 0;
    NumErr = 0;
    for j = 1:Ntry
        

        SymData = zeros(1, 2);
        BitData = randsrc(1,2,[0 1]);
        index0 = find(BitData == 0);
        SymData(index0) = -1;
        index1 = find(BitData == 1);
        SymData(index1) = 1;
        x1 = SymData(1);
        x2 = SymData(2);
        

        n11 = sqrt(sigma_n/2) * (randn(1,1) + 1i *randn(1,1));
        n12 = sqrt(sigma_n/2) * (randn(1,1) + 1i *randn(1,1));
        n21 = sqrt(sigma_n/2) * (randn(1,1) + 1i *randn(1,1));
        n22 = sqrt(sigma_n/2) * (randn(1,1) + 1i *randn(1,1));
        

        h11 = sqrt(sigma_h/2) * (randn(1,1) + 1i *randn(1,1));
        h12 = sqrt(sigma_h/2) * (randn(1,1) + 1i *randn(1,1));
        h21 = sqrt(sigma_h/2) * (randn(1,1) + 1i *randn(1,1));
        h22 = sqrt(sigma_h/2) * (randn(1,1) + 1i *randn(1,1));
        

        y11 = sqrt(P(i) *d^-alpha /2) *h11 *x1 + ...
              sqrt(P(i) *d^-alpha /2) *h12 *x2 + n11;
        y12 = - sqrt(P(i) *d^-alpha /2) *h11 * conj(x2) + ...
                sqrt(P(i) *d^-alpha /2) *h12 *conj(x1) + n12;
        y21 = sqrt(P(i) *d^-alpha /2) *h21 *x1 + ...
              sqrt(P(i) *d^-alpha /2) *h22 *x2 + n21;
        y22 = - sqrt(P(i) *d^-alpha /2) *h21 * conj(x2) + ...
                sqrt(P(i) *d^-alpha /2) *h22 *conj(x1) + n22;
        

        y1 = conj(h11) * y11 + h12 * conj(y12) + conj(h21) * y21 + h22 * conj(y22);
        y2 = conj(h12) * y11 - h11 * conj(y12) + conj(h22) * y21 - h21 * conj(y22);
        Sum = abs(h11)^2 + abs(h12)^2 + abs(h21)^2 + abs(h22)^2;
        z1 = y1 /(sqrt(P(i) *d^-alpha /2) *Sum);
        z2 = y2 /(sqrt(P(i) *d^-alpha /2) *Sum);
        Rez = [real(z1)  real(z2)];
        
        BitDemod = zeros(1,2);
        index0 = find(Rez < 0);
        BitDemod(index0) = 0;
        index1 = find(Rez >= 0);
        BitDemod(index1) = 1;
        

        [num, rate] = biterr(BitData,BitDemod);
        NumErr = NumErr + num;
        

        R = log2(1 + P(i) *d^-alpha * Sum / (2 * sigma_n));
        Total_R = Total_R + R;
    end
    
    R_Ala_av(i) = Total_R /Ntry;
    BER_Ala(i) = NumErr /(2*Ntry); 
    

    a = P(i) *d^-alpha *sigma_h / (2 * sigma_n);
    b = sqrt(1 + 1/a);
    BER_Ala_LT(i) = (16 *a^3 *(b - 1)  +  8 *a^2 *(6 *b - 7) ...
                    + a *(48 *b - 70)  + 16 *b - 35) / (32 *b *(a + 1)^3);
    
    fx = @(x) log2(1 + a* x)  .*  x.^3  .*  exp(-x);
    R_Ala_avLT(i) = 1/6 * integral(fx, 0, inf);
    
end

BER_ttLT = [0.1678,0.1469,0.1271,0.1088,0.0922,...
            0.0774,0.0482,0.0289,0.0169,0.0097];
BER_TASSC_LT = [0.0575,0.0417,0.0290,0.0193,0.0122,...
                0.00744,0.00175,0.00031,4.691e-05,5.9751e-06];        
R_SVD_av_Check = [1.8254,2.0746,2.3421,2.6334,2.9330,...
                  3.2572,4.1873,5.2468,6.4540,7.7672];
R_noPre_av_Check = [1.4381,1.6826,1.9486,2.2506,2.5638,...
                    2.9212,3.9011,5.0605,6.3194,7.6861];
R_tt_avLT = [0.7311,0.8576,0.9988,1.1549,1.3260,1.5117, ...
             2.0372,2.6408,3.3086,4.0261];
R_TASSC_avLT = [1.3232,1.5241,1.7415,1.9743,2.2215,2.4816,...
                3.1790,3.9270,4.7081,5.5097];
            
figure(1)
semilogy(SNRdB,BER_ttLT,'b--','linewidth',1.8);
hold on;
semilogy(SNRdB,BER_TASSC_LT,'g--','linewidth',1.8);
semilogy(SNRdB,BER_Ala_LT,'r--','linewidth',1.4); 
semilogy(SNRdB,BER_Ala,'ko','linewidth',1.4);
xlabel('SNR (dB)'); ylabel('BER');
legend('Standard Diversity','TAS/SC Diversity',...
       'Alamouti Diversity');

figure(2)
plot(SNRdB,R_noPre_av_Check,'rx','linewidth',1.8);
hold on;
plot(SNRdB,R_SVD_av_Check,'c--','linewidth',1.4);
plot(SNRdB,R_tt_avLT,'b--','linewidth',1.4);
plot(SNRdB,R_TASSC_avLT,'k--','linewidth',1.4);
plot(SNRdB,R_Ala_avLT,'m--','linewidth',1.4); hold on;
plot(SNRdB,R_Ala_av,'ko','linewidth',1.4);
xlabel('SNR (dB)'); ylabel('Average Capacity');
legend('Without CSI','SVD','Standard Diversity',...
       'TAS/SC Diversity','Alamouti Diversity');

