clc; clear; close all;
% Run the assigned wireless-communications simulation for this lab question.
 
N = 64;
Nd = 48;
Np = 4;
Nz = 12;
Nc = N/4;
 
sigma_ndB = -30:2:-20; 
sigma_n = 10.^(sigma_ndB/10);
 

L = 2;
sigma_h = 1;
 

PL = 1*ones(1,Np);
 

Ntry = 10^4;
BER_es_DFT = zeros(1,length(sigma_ndB));
BER_hh = zeros(1,length(sigma_ndB));
for i = 1:length(sigma_ndB)
    
    NumErr = 0;
    for j = 1:Ntry


        SymData = zeros(1, Nd);
        BitData = randsrc(1,Nd,[0 1]);
        index0 = find(BitData == 0);
        SymData(index0) = -1;
        index1 = find(BitData == 1);
        SymData(index1) = 1;
        

        S = [zeros(1,6)  SymData(1:5)   PL(1) ...
                         SymData(6:20)  PL(2) ...
                         SymData(21:33) PL(3) ...
                         SymData(34:45) PL(4) ...
                         SymData(46:48) zeros(1,6)];
        

        s_ifft = ifft(S);
        

        s_cp = [s_ifft(N-Nc+1:N)  s_ifft];
        
        


        h = sqrt(sigma_h/2) * (randn(1,L) + 1i*randn(1,L));
        


        y_temp = conv(s_cp, h);
        n = sqrt(sigma_n(i)/2) * (randn(1,N+Nc+L-1) + 1i*randn(1,N+Nc+L-1));
        y = y_temp + n;
        

        yt_cp = y(Nc+1 : N+Nc);
        

        Y = fft(yt_cp);
        
        Y_PL = [Y(12) Y(28) Y(42) Y(55)];
        VT_PL = [12 28 42 55];
        H_temp = Y_PL ./ PL;
        H_LS = interp1(VT_PL, H_temp, 1:N, 'spline');

        hes_LS = ifft(H_LS);
        hes_DFT = hes_LS(1:L);
        H_es = fft(hes_DFT,N);

        

        T = Y ./ H_es;
        Z = [T(7:11)  T(13:27)  T(29:41)  T(43:54)  T(56:58)];
        
        Rez = real(Z);
        BitDemod = zeros(1,Nd);
        index0 = find(Rez < 0);
        BitDemod(index0) = 0;
        index1 = find(Rez >= 0);
        BitDemod(index1) = 1;
        

        [num, rate] = biterr(BitData,BitDemod);
        NumErr = NumErr + num;
      
    end
    
    BER_es_DFT(i) = NumErr/(Ntry*Nd);
    

    gama = L *sigma_h / (N *sigma_n(i));
    BER_hh(i) = 1/2 * ( 1 - sqrt(gama/(1+gama)) );
    
end
 
BER_es_LS =[0.0184  0.0269  0.0408  0.0617  0.0895  0.1269];
BER_es_DFT
BER_hh
 
figure(1)
semilogy(sigma_ndB, BER_es_LS,'r--o','linewidth',1.6); hold on;
semilogy(sigma_ndB, BER_es_DFT,'g:s','linewidth',1.8);
semilogy(sigma_ndB, BER_hh,'b-d','linewidth',1.6); 
xlabel('\sigma_n^2 (dB)'); ylabel('BER');
legend('LS Estimate', 'DFT Estimate', 'Perfect CSI');
