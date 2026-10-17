# Innervated breast reconstruction restores breast representations in the brain: a 7T fMRI study

Code and data to reproduce the figures of:

> Bubberman J*, van den Hurk J*..., Peters J. *Innervated breast reconstruction restores breast representations in the brain: a 7T functional MRI study.* iScience (2026). DOI: [to be added]

## Contents

```
data/        processed, de-identified data used for the figures (.mat)
code/        MATLAB scripts, one per figure (fig2_mvpa.m, fig3_selectivity_size.m, fig4_dropoff.m, ...)
figures/     output folder (created by the scripts)
```

## Data

`data/` contains the subject-level summary measures entering the statistics and figures: Semmes–Weinstein monofilament (SWM) scores, S1 site-cluster activity, selectivity and size per stimulation site (NA, MU, LL, CN), MVPA classification accuracies, and representational dissimilarity matrices. Group labels: `Mastectomy`, `DIEPmin` (non-innervated DIEP flap), `DIEPplus` (innervated DIEP flap).

Raw and preprocessed fMRI data cannot be shared publically: under the medical-ethical approval for this study we are legally restricted from distributing patient-sensitive data. Requests for additional data can be addressed to the corresponding author and will be evaluated under the applicable ethical and legal frameworks.

## Requirements

MATLAB. No other toolboxes are required. Tested on MATLAB version 2026a

## Usage

```matlab
cd code
make_all_figures        % runs every figure script, writes to ../figures
fig3_selectivity_size   % or run a single figure
```

Permutation tests use a fixed random seed (`rng(1)`), so reported P values are reproduced exactly.

## Figure–script map

| Figure | Script | Content |
|---|---|---|
| Fig. 2 | `fig2_mvpa.m` | MVPA classification accuracies per group and site pair |
| Fig. 3 | `fig3_selectivity_size.m` | Cluster selectivity and size distributions (ILR balances) |
| Fig. 4 | `fig4_dropoff.m` | Response drop-off from stimulated to remote clusters |
| Suppl. Fig. 1 | `sfig1_rdm.m` | RDMs, group comparison, Kendall's τA |
| Suppl. Figs. 2–4 | `sfig2_4_*.m` | Cluster size, activity and selectivity details |

## License and citation

Code: MIT License. Data: CC BY 4.0. Please cite the paper above when using this material.

Contact: Judith Peters, Maastricht University — j.peters at maastrichtuniversity.nl
