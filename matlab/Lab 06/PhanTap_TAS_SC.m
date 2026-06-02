clc; clear; close all;
% Simulate transmit antenna selection with selection combining for 2x2 Rayleigh MIMO.


SNRdB = [5:10   12.5: 2.5: 20];  SNR = 10.^(SNRdB/10);
sigma_n = 10^-3;
P = SNR * sigma_n;
sigma_h = 1;

d = 2; alpha = 2;

Ntry = 6*10^4;

R_TASSC_av = zeros(1,length(SNRdB));
BER_TASSC = zeros(1,length(SNRdB));
R_TASSC_avLT = zeros(1,length(SNRdB));
BER_TASSC_LT = zeros(1,length(SNRdB));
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
        

        n = sqrt(sigma_n/2) * (randn(1,1) + 1i *randn(1,1));
        

        h11 = sqrt(sigma_h/2) * (randn(1,1) + 1i *randn(1,1));
        h12 = sqrt(sigma_h/2) * (randn(1,1) + 1i *randn(1,1));
        h21 = sqrt(sigma_h/2) * (randn(1,1) + 1i *randn(1,1));
        h22 = sqrt(sigma_h/2) * (randn(1,1) + 1i *randn(1,1));
        Arr_h = [h11, h12, h21, h22];
        Arr_abs = abs(Arr_h).^2;
        index = find(Arr_abs == max(Arr_abs));
        h = Arr_h(index);
        

        y = sqrt(P(i) *d^-alpha) *h *x + n;
        

        z = y /(sqrt(P(i) *d^-alpha) *h);
        Rez = real(z);
        
        BitDemod = zeros(1,1);
        index0 = find(Rez < 0);
        BitDemod(index0) = 0;
        index1 = find(Rez >= 0);
        BitDemod(index1) = 1;
        

        [num, rate] = biterr(BitData,BitDemod);
        NumErr = NumErr + num;
        

        R = log2(1 + P(i) *d^-alpha * abs(h)^2 / sigma_n);
        Total_R = Total_R + R;
    end
    
    R_TASSC_av(i) = Total_R /Ntry;
    BER_TASSC(i) = NumErr /Ntry; 
    

    a = P(i) *d^-alpha *sigma_h /sigma_n;
    
    BER_TASSC_LT(i) = 1/2 *(1 - 4 *sqrt(a / (1 + a)) ...
                              + 6 *sqrt(a / (2 + a)) ...
                              - 4 *sqrt(a / (3 + a)) ...
                              +    sqrt(a / (4 + a)));
                          
    R_TASSC_avLT(i) = 1/ log(2) * (4 *exp(1/a) * expint(1/a) ...
                                 - 6 *exp(2/a) * expint(2/a) ...
                                 + 4 *exp(3/a) * expint(3/a) ...
                                 -    exp(4/a) * expint(4/a));
    
end
BER_TASSC_LT
R_TASSC_avLT

BER_ttLT = [0.1678,0.1469,0.1271,0.1088,0.0922,...
            0.0774,0.0482,0.0289,0.0169,0.0097];
R_SVD_av_Check = [1.8254,2.0746,2.3421,2.6334,2.9330,...
                  3.2572,4.1873,5.2468,6.4540,7.7672];
R_noPre_av_Check = [1.4381,1.6826,1.9486,2.2506,2.5638,...
                    2.9212,3.9011,5.0605,6.3194,7.6861];
R_tt_avLT = [0.7311,0.8576,0.9988,1.1549,1.3260,1.5117, ...
             2.0372,2.6408,3.3086,4.0261];            
            
figure(1)
semilogy(SNRdB,BER_ttLT,'b--','linewidth',1.8);
hold on;
semilogy(SNRdB,BER_TASSC_LT,'r--','linewidth',1.4);
semilogy(SNRdB,BER_TASSC,'ko','linewidth',1.4);
xlabel('SNR (dB)'); ylabel('BER');
legend('Standard Diversity','TAS/SC Diversity');

figure(2)
plot(SNRdB,R_noPre_av_Check,'rx','linewidth',1.8);
hold on;
plot(SNRdB,R_SVD_av_Check,'c--','linewidth',1.4);
plot(SNRdB,R_tt_avLT,'b--','linewidth',1.4);
plot(SNRdB,R_TASSC_avLT,'m--','linewidth',1.4);
plot(SNRdB,R_TASSC_av,'ko','linewidth',1.4);
xlabel('SNR (dB)'); ylabel('Average Capacity');
legend('Without CSI','SVD','Standard Diversity','TAS/SC Diversity');

