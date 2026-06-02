function [h_es] = a0_LMS(sigma_n, h, L)
% Estimate channel coefficients with the LMS adaptive algorithm.
    

    N = 10^5;
    xt = randsrc(1,N,[-1 1]);
    y_temp = conv(xt, h);
    n = sqrt(sigma_n /2) *randn(1, length(y_temp)) + 1i *sqrt(sigma_n /2) *randn(1, length(y_temp));
    yt = y_temp + n;
    

    muy = 10^-2;
    xt = [zeros(1,L-1) xt];
    w = [1  zeros(1, L - 1)];
    for n = 1:N
        U = xt(n  :  n + L -1);
        U = flip(U);
        e = yt(n) - U * w.';
        w = w  +  muy * conj(U) * e;
    end
    h_es = w;
    
end
