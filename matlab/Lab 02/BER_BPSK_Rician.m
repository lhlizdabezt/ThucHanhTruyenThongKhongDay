function [BER_Rician, BER_Ray] = BER_BPSK_Rician(SNRdB, Ntry, sigma_h, s2, sigma_n, P, d, alpha)
% Compute Monte Carlo BPSK BER over a Rician fading channel.
 
BER_Rician = zeros(1,length(SNRdB));
BER_Ray = zeros(1,length(SNRdB));
 
for i=1:length(SNRdB)
    

    SymData = zeros(1, Ntry);
    BitData = randsrc(1,Ntry,[0 1]);
    index0 = find(BitData == 0);
    SymData(index0) = -1;
    index1 = find(BitData == 1);
    SymData(index1) = 1;
 

    hRayI = sqrt(sigma_h/2) *randn(1, Ntry);
    hRayQ = sqrt(sigma_h/2) *randn(1, Ntry);
 

    hLosI = sqrt(s2);
    hLosQ = 0;
 
    hI = hRayI + hLosI;
    hQ = hRayQ + hLosQ;
    
    h = hI + 1i *hQ;
 

    n = sqrt(sigma_n/2) *randn(1, Ntry) + 1i *sqrt(sigma_n/2) *randn(1, Ntry);
 

    y = sqrt(P(i) *d^-alpha) *h .* SymData + n;
 

    z = y ./ (sqrt(P(i) *d^-alpha) *h);
    Rez = real(z);
 
    BitDemod = zeros(1,Ntry);
    index0 = find(Rez < 0);
    BitDemod(index0) = 0;
    index1 = find(Rez >= 0);
    BitDemod(index1) = 1;
    

    [num, rate] = biterr(BitData,BitDemod);
    BER_Rician(i) = rate;
 

    gama_av = P(i) *d^-alpha *sigma_h / sigma_n;
    BER_Ray(i) = 1/2 *(1 - sqrt(gama_av / (1 + gama_av)));
    
end

end
