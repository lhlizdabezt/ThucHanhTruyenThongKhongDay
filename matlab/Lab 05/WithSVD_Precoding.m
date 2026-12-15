clc; clear; close all;
% Lab 5. Compare two BER definitions for BPSK on a 2 x 2 SVD link.
SNRdB = [5:10 12.5:2.5:25];
sigma_n = 1e-3;
P = 10.^(SNRdB/10) * sigma_n;
sigma_h = 1;
d = 2;
alpha = 2;
path_gain = d^(-alpha);
Ntry = 20000;

R_SVD_av = zeros(size(SNRdB));
BER_SVD = zeros(size(SNRdB));
BER_active = zeros(size(SNRdB));
active_bits = zeros(size(SNRdB));

for i = 1:numel(SNRdB)
    total_rate = 0;
    all_errors = 0;
    active_errors = 0;
    for j = 1:Ntry
        H = sqrt(sigma_h/2) * (randn(2) + 1i * randn(2));
        [U, S, V] = svd(H);
        gain = path_gain * diag(S).^2 / sigma_n;
        power = allocate_svd_power(gain, P(i));
        active = power > 0;

        bits = randi([0 1], 2, 1);
        symbols = 2 * bits - 1;
        X = V * (sqrt(power) .* symbols);
        noise = sqrt(sigma_n/2) * (randn(2,1) + 1i * randn(2,1));
        Y = sqrt(path_gain) * H * X + noise;

        % Each active gain is positive, so BPSK decisions need only the
        % sign of the rotated observation. An idle mode carries noise alone.
        errors = (real(U' * Y) >= 0) ~= bits;
        all_errors = all_errors + sum(errors);
        active_errors = active_errors + sum(errors(active));
        active_bits(i) = active_bits(i) + sum(active);
        total_rate = total_rate + sum(log2(1 + gain .* power));
    end
    R_SVD_av(i) = total_rate / Ntry;
    BER_SVD(i) = all_errors / (2 * Ntry);
    assert(active_bits(i) > 0);
    BER_active(i) = active_errors / active_bits(i);
end

disp('SNR (dB), two-slot BER, active BER, active bits, capacity (bit/s/Hz)');
disp([SNRdB(:) BER_SVD(:) BER_active(:) active_bits(:) R_SVD_av(:)]);

% Saved classroom series for comparison. They use the two-slot convention.
BER_ZF_Check = [0.2336,0.2130,0.1906,0.1699,0.1460,0.1270,0.0869, ...
                 0.0536,0.0294,0.0186,0.0110,0.0061];
BER_MMSE_Check = [0.1636,0.1463,0.1267,0.1084,0.0932,0.0772,0.0500,...
                  0.0291,0.0176,0.0097,0.0060,0.0034];
BER_SVD_Check = [0.2455,0.2274,0.2181,0.2034,0.1873,0.1701,...
                 0.1261,0.0876,0.0570,0.0339,0.0212,0.0123];
R_SVD_av_Check = [1.8254,2.0746,2.3421,2.6334,2.9330,3.2572,...
                  4.1873,5.2468,6.4540,7.7672,9.1843,10.6860];
R_noPre_av_Check = [1.4381,1.6826,1.9486,2.2506,2.5638,2.9212,3.9011,...
                    5.0605,6.3194,7.6861,9.1522,10.6632];

figure(1)
semilogy(SNRdB, BER_ZF_Check, 'r-', 'LineWidth', 1.4);
hold on;
semilogy(SNRdB, BER_MMSE_Check, 'b--', 'LineWidth', 1.4);
semilogy(SNRdB, BER_SVD, 'g-.', 'LineWidth', 1.4);
semilogy(SNRdB, BER_SVD_Check, 'ko', 'MarkerSize', 5);
semilogy(SNRdB, BER_active, 'm-s', 'LineWidth', 1.4);
xlabel('SNR (dB)'); ylabel('Bit error rate'); grid on;
legend('ZF reference', 'MMSE reference', 'SVD, both slots', ...
       'SVD reference', 'SVD, active modes', 'Location', 'southwest');

figure(2)
plot(SNRdB, R_SVD_av, 'r--', 'LineWidth', 1.8);
hold on;
plot(SNRdB, R_noPre_av_Check, 'b-', 'LineWidth', 1.8);
plot(SNRdB, R_SVD_av_Check, 'ko', 'MarkerSize', 5);
xlabel('SNR (dB)'); ylabel('Average capacity (bit/s/Hz)'); grid on;
legend('SVD simulation', 'Equal-power reference', 'SVD reference', ...
       'Location', 'northwest');
