clc; clear; close all;
% Run the assigned wireless-communications simulation for this lab question.
 
N = 64;
Nd = 48;
Np = 4;
Nz = 12;
Nc = N/4;
 
sigma_ndB = -30:2:-15; 
sigma_n = 10.^(sigma_ndB/10);
 

L = 10;
sigma_h = 1;
 

PL = 1*ones(1,Np);
 

Ntry = 10^4;
BER_simul = zeros(1,length(sigma_ndB));
BER_theo = zeros(1,length(sigma_ndB));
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
        H = fft(h,N);
        T = Y ./ H;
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
    
    BER_simul(i) = NumErr/(Ntry*Nd);
    

    gama = L *sigma_h / (N *sigma_n(i));
    BER_theo(i) = 1/2 * ( 1 - sqrt(gama/(1+gama)) );
    
end
 
BER_simul
BER_theo
 
figure(1)
semilogy(sigma_ndB, BER_theo,'r--','linewidth',1.6); hold on;
semilogy(sigma_ndB, BER_simul,'b*','linewidth',1.6,'markersize',8); 
xlabel('\sigma_n^2 (dB)'); ylabel('BER');
legend('Theory', 'Simulation')
