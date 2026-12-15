function power = allocate_svd_power(gain, total)
%ALLOCATE_SVD_POWER Two spatial modes, sorted by decreasing nonnegative gain.
% The input gains include path attenuation and inverse noise power.
    gain = gain(:);
    assert(numel(gain) == 2 && isreal(gain) && all(isfinite(gain)));
    assert(gain(1) >= gain(2) && gain(2) >= 0);
    assert(isscalar(total) && isreal(total) && isfinite(total) && total >= 0);

    if gain(1) == 0
        % A zero channel cannot carry either stream.
        power = [0; 0];
    elseif gain(2) == 0
        power = [total; 0];
    else
        threshold = 1 / gain(2) - 1 / gain(1);
        weak = max(0, (total - threshold) / 2);
        power = [total - weak; weak];
    end
end
