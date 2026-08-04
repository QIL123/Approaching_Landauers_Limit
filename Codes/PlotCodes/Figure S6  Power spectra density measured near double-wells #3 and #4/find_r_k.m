function [a, c, r_k, find_r_k_fig] = find_r_k(freq, spectra, lower_cutoff, upper_cutoff, filter_value, amplitude, driving_freq)
    [currentFolder, ~, ~] = fileparts(mfilename('fullpath'));
    addpath(genpath(currentFolder +  "\FMINSEARCHBND"))

    lower_cutoff_inx = find(freq >= lower_cutoff, 1);
    upper_cutoff_inx = find(freq >= upper_cutoff, 1);
    if isempty(upper_cutoff_inx)
        upper_cutoff_inx = length(spectra);
    end
    freq_band = reshape(freq(lower_cutoff_inx : upper_cutoff_inx), upper_cutoff_inx - lower_cutoff_inx + 1, 1);
    spectra_band = reshape(spectra(lower_cutoff_inx : upper_cutoff_inx), upper_cutoff_inx - lower_cutoff_inx + 1, 1);
    find_r_k_fig = figure;
    subplot(1, 3, 1)
    loglog(freq_band, spectra_band)
    hold on
    spectra_band = filter_diff(spectra_band, freq_band, filter_value);
    loglog(freq_band, spectra_band)
    legend("raw data", "filtered data")


    
    analytical_formula = @(x) x(1) ./ (4 * (x(2) ^ 2) + (2 * pi * freq_band) .^ 2) + x(3);
    minimize_fun = @(x) sum((spectra_band - analytical_formula(x)) .^ 2);
    [x, xi_squared] = fminsearch(minimize_fun, [1, mean(freq_band), mean(spectra_band(end-20 : end))]);
    a = x(1);
    r_k = x(2);
    c = x(3);
   
%     xi_squared_lim=xi_squared*2;
%     y=[a 3800 c]; %vortex 4 limits
%     y=[a 2700 c]; %vortex 4 limits
%     
%     y=[a 10000 c]; %vortex 3 limits
%     y=[a 4500 c]; %vortex 3 limits
%     xi_squared_check=sum((spectra_band-analytical_formula(y)).^2)

    fit_line = (a ./ (4 * (r_k ^ 2) + (2 * pi * freq_band) .^ 2)) + c;
    subplot(1, 3, 2)
    loglog(freq_band, spectra_band)
    hold on
    loglog(freq_band, fit_line)
    legend("data", "fit")
    

    subplot(1, 3, 3)
    fit_line_full = (a ./ (4 * (r_k ^ 2) + (2 * pi * freq) .^ 2)) + c;
    loglog(freq, spectra)
    hold on
    loglog(freq, fit_line_full)
    legend("data", "fit")
    sgtitle(["amplitude = " + num2str(amplitude) + " [V] , driving freq = " + num2str(driving_freq) + " [Hz]",...
        "range = " + lower_cutoff + " - " + upper_cutoff + " Hz"])
end