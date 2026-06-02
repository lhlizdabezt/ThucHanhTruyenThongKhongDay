function [c] = a0_HeSo_BCB_ZF(N, L, h)
% Compute zero-forcing equalizer coefficients.

q = [zeros(1, N - 1)  1  zeros(1, L - 1)];
 

H = [];
for i = 1:N
    Temp = [zeros(1, i - 1)  h  zeros(1, N - i)];
    H = [H  ;  Temp];
end
 

c = q * H' * (H * H')^-1;

end
