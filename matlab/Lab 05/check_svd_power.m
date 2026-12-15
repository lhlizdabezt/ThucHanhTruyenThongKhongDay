function check_svd_power()
%CHECK_SVD_POWER Verify limits, conservation and the two-mode power split.
    cases = [4 0 2 2 0; 0 0 2 0 0; 3 3 2 1 1; 4 1 .5 .5 0; ...
             4 1 .75 .75 0; 4 1 1 .875 .125; 4 1 0 0 0];
    for k = 1:size(cases,1)
        row = cases(k,:);
        p = allocate_svd_power(row(1:2), row(3));
        assert(max(abs(p - row(4:5).')) < 1e-12);
    end
    count = 0;
    for strong = [0.1 1 10 100]
        for ratio = [0 0.01 0.25 0.5 1]
            gain = strong * [1; ratio];
            for total = [0.01 0.1 1 10 100]
                p = allocate_svd_power(gain, total);
                assert(all(isfinite(p)) && all(p >= 0));
                assert(abs(sum(p) - total) < 1e-12);
                trial = linspace(0, total, 1001);
                rates = log2(1 + gain(1) * trial) + ...
                        log2(1 + gain(2) * (total - trial));
                assert(sum(log2(1 + gain .* p)) + 1e-12 >= max(rates));
                count = count + 1;
            end
        end
    end
    fprintf('Passed %d limit cases and %d allocation sweeps.\n', size(cases,1), count);
end
