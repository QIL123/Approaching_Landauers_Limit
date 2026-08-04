function [spectra_new] = filter_diff(spectra, freq, threshold_num)
    diff_val_sum = 0;
    for i = 2 : length(spectra)
        diff_val = (spectra(i) - spectra(i - 1)) / (freq(i) - freq(i - 1));
        diff_val_sum = diff_val_sum + abs(diff_val);
    end
    diff_val_avg = diff_val_sum / (length(spectra) - 64);
    spectra_new = zeros(size(spectra));
    spectra_new(1) = spectra(1);
    for i = 2 : length(spectra)
        diff_val = (spectra(i) - spectra(i - 1)) / (freq(i) - freq(i - 1));
        if abs(diff_val) > diff_val_avg * threshold_num
            spectra_new(i) = spectra_new(i - 1);
        else
            spectra_new(i) = spectra(i);
        end
    end
end
