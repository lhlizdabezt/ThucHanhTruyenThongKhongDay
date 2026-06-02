clc; clear; close all;
% Run the assigned wireless-communications simulation for this lab question.
 

h = [0.9 0.4 0.1 0.05 -0.01 ];
L = length(h);
 

N = 8;
 

sigma_ndB = -5; 
sigma_n = 10.^(sigma_ndB/10)


P = 1;


c = a1_HeSo_BCB_MMSE(N, L, h, P, sigma_n)

