function render_wireless_evidence()
% Render two figures from the original lab scripts.
root = fileparts(fileparts(mfilename('fullpath')));
output = fullfile(root, 'assets', 'plots');
if ~isfolder(output)
    mkdir(output);
end
oldVisibility = get(groot, 'DefaultFigureVisible');
cleanup = onCleanup(@() set(groot, 'DefaultFigureVisible', oldVisibility));
set(groot, 'DefaultFigureVisible', 'off');

rng(2026, 'twister');
run_lab(fullfile(root, 'matlab', 'Lab 02', 'a0__BER_BPSK_Rayleigh.m'));
ax = gca;
lines = flipud(findobj(ax, 'Type', 'line'));
assert(numel(lines) == 3, 'Expected the three Lab 02 series.');
assert(max(abs(lines(1).YData - lines(2).YData)) < 0.01, ...
    'Rayleigh simulation diverges from its analytical reference.');
title(ax, 'BPSK Bit Error Rate in Rayleigh Fading');
xlabel(ax, 'Nominal SNR (dB)');
ylabel(ax, 'Bit Error Rate');
legend(ax, lines, {'Rayleigh theory', 'Rayleigh simulation', 'AWGN theory'}, ...
    'Location', 'southwest');
xlim(ax, [-0.4 30.4]);
export_lab_plot(ax, fullfile(output, 'lab-02-bpsk-rayleigh-ber.png'));

rng(2026, 'twister');
run_lab(fullfile(root, 'matlab', 'Lab 04', 'Cau_3.m'));
ax = gca;
lines = flipud(findobj(ax, 'Type', 'line'));
assert(numel(lines) == 3, 'Expected the three Lab 04 series.');
assert(all(lines(2).YData > 0 & lines(2).YData < 1), 'Expected valid Lab 04 BER values.');
title(ax, 'OFDM Bit Error Rate by Channel Estimate');
xlabel(ax, 'Noise Variance (dB)');
ylabel(ax, 'Bit Error Rate');
legend(ax, lines, {'LS reference', 'DFT-refined estimate', 'Perfect-CSI reference'}, ...
    'Location', 'northwest');
xlim(ax, [-30.25 -19.75]);
export_lab_plot(ax, fullfile(output, 'lab-04-ofdm-channel-estimation-ber.png'));
end

function run_lab(file)
% Several course scripts clear the workspace and close old figures.
run(file);
end

function export_lab_plot(ax, filename)
fig = ancestor(ax, 'figure');
fig.Position = [100 100 720 430];
fig.Color = 'white';
ax.Color = 'white';
ax.XColor = [0.13 0.18 0.25];
ax.YColor = ax.XColor;
ax.Title.Color = ax.XColor;
ax.FontSize = 12;
ax.Layer = 'top';
ax.GridColor = [0.45 0.53 0.62];
ax.XMinorGrid = 'off';
ax.YMinorGrid = 'off';
lines = flipud(findobj(ax, 'Type', 'line'));
palette = [0.09 0.31 0.58; 0.02 0.41 0.35; 0.65 0.25 0.05];
for index = 1:numel(lines)
    lines(index).Color = palette(index, :);
end
key = legend(ax);
key.Color = 'white';
key.TextColor = ax.XColor;
key.EdgeColor = [0.73 0.78 0.84];
grid(ax, 'on');
exportgraphics(fig, filename, 'Resolution', 160, 'BackgroundColor', 'white', 'Padding', 12);
close(fig);
end
