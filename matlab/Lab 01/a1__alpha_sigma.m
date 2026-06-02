clc; clear; close all;
% Estimate the path-loss exponent and log-normal shadowing variance from measured path-loss data.

f = 900*10^6;
c = 3*10^8;
lamda = c/f;
d0 = 1;

K = 20*log10(lamda/(4*pi*d0));


d = [5 25 65 110 400 1000];
G = [-60 -80 -105 -115 -135 -150];
N = length(d);


syms alpha;
Falpha = 0;
for i = 1:N
    Hi = K - 10* alpha *log10(d(i)/d0);
    Falpha = Falpha + (G(i) - Hi)^2;
end

Falpha = (1/N) * Falpha;
Falpha = simplify(Falpha);


Falpha_diff = diff(Falpha,alpha);

alpha_opt = vpasolve(Falpha_diff == 0,alpha);
alpha_opt = double(alpha_opt)


sigmaPsiDb = subs(Falpha, alpha_opt);
sigmaPsiDb = double(sigmaPsiDb)


d_dd = [50 150 200 300];
G_dd = K -10 *alpha_opt * log10(d_dd/d0)




