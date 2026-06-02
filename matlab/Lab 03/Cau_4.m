clc; clear; close all;
% Run the assigned wireless-communications simulation for this lab question.
 
Ns = 10^5;
sigma_ndB = -8:0.5:-2; 
sigma_n = 10.^(sigma_ndB/10);
 

h = [0.8+1i*0.2   0.3-1i*0.15    -0.05+1i*0.01];
L = length(h);
 
N = 10;


BER_ZF = zeros(1,length(sigma_ndB));
BER_MMSE = zeros(1,length(sigma_ndB));
for i = 1:length(sigma_ndB)
    

    SymData = zeros(1, Ns);
    BitData = randsrc(1,Ns,[0 1]);
    index0 = find(BitData == 0);
    SymData(index0) = -1;
    index1 = find(BitData == 1);
    SymData(index1) = 1;
    P = 1;
    

    y_temp = conv(SymData,h);
    n = sqrt(sigma_n(i)/2) *(randn(1,Ns+L-1) + 1i*randn(1,Ns+L-1));
    y = y_temp + n;
    
    

    [h_es] = a0_LMS(sigma_n(i), h, L);
    
    
    
    y = [y zeros(1,N-L)];
    

    [c_ZF] = a0_HeSo_BCB_ZF(N, L, h_es);
    
    z = zeros(1,Ns);
    for j = 1:Ns
        Y = y(:,j:j+N-1);
        Y = transpose(flip(Y));
        z(j) = c_ZF *Y;
    end
    
    Rez = real(z);
    BitDemod = zeros(1,Ns);
    index0 = find(Rez < 0);
    BitDemod(index0) = 0;
    index1 = find(Rez >= 0);
    BitDemod(index1) = 1;
    

    [num, rate] = biterr(BitData, BitDemod);
    BER_ZF(i) = rate;
    
    
    
    

    c_MMSE = a1_HeSo_BCB_MMSE(N, L, h_es, P, sigma_n(i));
 
    z = zeros(1,Ns);
    for j = 1:Ns
        Y = y(:,j:j+N-1);
        Y = transpose(flip(Y));
        z(j) = c_MMSE*Y;
    end
    
    Rez = real(z);
    BitDemod = zeros(1,Ns);
    index0 = find(Rez < 0);
    BitDemod(index0) = 0;
    index1 = find(Rez >= 0);
    BitDemod(index1) = 1;
    

    [num, rate] = biterr(BitData, BitDemod);
    BER_MMSE(i) = rate;
    
    
end

BER_ZF = smooth(sigma_ndB, BER_ZF,0.1,'rloess');
BER_MMSE = smooth(sigma_ndB, BER_MMSE,0.1,'rloess');
 
figure(1)
semilogy(sigma_ndB, BER_ZF, 'b-o','linewidth',1.6); hold on;
semilogy(sigma_ndB, BER_MMSE,'r--d','linewidth',1.6);
xlabel('\sigma_n^2 (dB)'); ylabel('BER');
legend('ZF', 'MMSE')
