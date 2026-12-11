% function create_Fig3A_Fig3B
%% recreates Figure 3A and 3B of 
% Bubberman, Van den Hurk et al., "Innervated breast reconstruction restores
% breast representations in the brain: a 7T functional MRI study", iScience.
% Copyright (c) 2026 Judith Peters, Maastricht University
% SPDX-License-Identifier: MIT

load('data_Fig3A_Fig3B.mat',"pars","CxGrxMnSexVars")
% Variable | Content |
%`CxGrxMnSexVars` | conditions × groups × mean/SE × variables: site (`NA`, `LL`, `MU`, `CN`) × group (`DIEP+`, `DIEP-`) × statistic (1 = mean, 2 = SE) × variable (1 = selectivity, 2 = normalised activity, 3 = cluster size in %) |
%`pars` | struct | labels and plot settings: `Cnms` (site labels), `Groups` (group labels), `colG` (RGB colour per group), `vartys` (variable labels) |


varYlims=[.17 .28; .04 .105]; 
varYticks={.2:.05:.3,.05:.025:.1};

%% Bar plots
h=figure; set(h, 'Units','centimeters', 'Position',[0 0 30 10]); set(h, 'PaperPositionMode','auto'); movegui('center');
tiledlayout(h,1,2);
for vari=1:2
    nexttile 
    m=CxGrxMnSexVars(:,:,1,vari);
    hB = bar(m,'FaceColor',"none","LineWidth",2); 
    hold on
    for gi = 1:2
        drawnow;
        hE = errorbar(mean(hB(gi).XData + [hB(gi).XOffset],1), m(:,gi), CxGrxMnSexVars(:,gi,2,vari), CxGrxMnSexVars(:,gi,2,vari), 'LineStyle','none','Color',[.7 .7 .7]);
        set(hE, 'marker', 'none')
        hB(gi).EdgeColor=pars.colG(gi,:);
    end
    set(gca,'box','off'); set(gca,'TickDir','none')
    Yt=varYticks{vari};
    yticklabels(Yt); yticks(Yt);
    ylim(varYlims(vari,:));
    ylabel(pars.vartys(vari),"fontsize",15)
    xticklabels(pars.Cnms)
    legend(pars.Groups(1:2),'box','off',"Location","northeastoutside","fontsize",15)
    set(gca,"fontsize",14)
end
saveas(h,"Fig3A.tiff")

%% PIE chart condition per group 
h=figure; set(h, 'Units','centimeters', 'Position',[0 0 30 15]); set(h, 'PaperPositionMode','auto'); movegui('center');
tiledlayout(h,1,2);
colororder dye 
for gi=1:2
    nexttile;
    p = piechart(CxGrxMnSexVars(:,gi,1,3),pars.Cnms,"FontSize",13);
    p.StartAngle = 90;
    title(pars.Groups(gi))
end
saveas(h,"Fig3B.tiff")
