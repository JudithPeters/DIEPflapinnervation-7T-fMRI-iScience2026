% create_Fig4.m
%% Recreates Figure 4: decline of S1 cluster responses from the stimulated
% site cluster to remote site clusters, for innervated (DIEP+) and
% non-innervated (DIEP-) reconstructions. One panel per stimulated site.

% Copyright (c) 2026 Judith Peters, Maastricht University
% SPDX-License-Identifier: MIT

clear; clc
load("data_Fig4.mat", "Fig4", "pars")
% Variable : Content
% `Fig4.mean`, `Fig4.sem` : panel (stimulated site: `NA`, `MU`, `CN`, `LL`) × group (`DIEP+`, `DIEP-`) × site cluster on the x-axis; activity is expressed relative to the cluster of the stimulated site (= 0); `NaN` where a panel shows two clusters only
% `Fig4.Xcond`, `Fig4.Xlabels` : site clusters shown per panel, as indices into `pars.Cnms` and as labels
% `Fig4.panelTitles`, `Fig4.stimC` : stimulated site per panel, as label and as index into `pars.Cnms`
% `Fig4.ixCentre` : x-axis position of the stimulated-site cluster per panel
% `Fig4.centreSEM`, `Fig4.n` : centring flag for the SEM; n per group
% `pars` : as above, plus `nG` (number of groups plotted) and `Tyi`

h = figure('Units', 'centimeters', 'Position', [0 0 60 10], 'PaperPositionMode', 'auto');
movegui(h, 'center')
tiledlayout(h, 1, 4, 'TileSpacing', 'compact');

for stimi = 1:4
    nexttile; hold on
    nX = length(Fig4.Xcond{stimi});
    for gri = 1:2
        errorbar(1:nX, squeeze(Fig4.mean(stimi, gri, 1:nX)), squeeze(Fig4.sem(stimi, gri, 1:nX)), ...
                 'Color', pars.colG(gri,:), 'LineWidth', 3, 'DisplayName', pars.Groups{gri});
    end
    xlim([0.5 nX + 0.5]);
    xticks(1:nX); 
    xticklabels(Fig4.Xlabels{stimi});
    yticks([-.1 0]);  
    ylim([-.13 .015]);
    ylabel('Activity', 'FontSize', 16)
    title("stimulated: " + Fig4.panelTitles{stimi}, 'FontWeight', 'normal')
    legend('box', 'off', 'Location', 'northeastoutside', 'FontSize', 15)
    set(gca, 'Box', 'off', 'TickDir', 'none', 'FontSize', 14)
end

saveas(h, "Figure4.tiff")
