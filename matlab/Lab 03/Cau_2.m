clc; clear; close all;
% Run the assigned wireless-communications simulation for this lab question.
 

h = [0.9 0.4 0.1 0.05 -0.01 ];
L = length(h);
 

N = 8;
 

[c] = a0_HeSo_BCB_ZF(N, L, h)
