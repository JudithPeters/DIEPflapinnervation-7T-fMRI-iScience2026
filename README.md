# Innervated breast reconstruction restores breast representations in the brain: a 7T fMRI study

Code and data to reproduce Figures 3A, 3B and 4 of:

> Bubberman J*, van den Hurk J*..., Peters J. *Innervated breast reconstruction restores breast representations in the brain: a 7T functional MRI study.* iScience (2026). DOI: [to be added]

## Contents

```
code/
  create_Fig3A_Fig3B.m    Figure 3A (bar plots) and Figure 3B (pie charts)
  create_Fig4.m           Figure 4 (line plots)
data/
  data_Fig3A_Fig3B.mat    input of create_Fig3A_Fig3B.m
  data_Fig4.mat           input of create_Fig4.m
figures/
  Fig3A.tiff              output of create_Fig3A_Fig3B.m
  Fig3B.tiff              output of create_Fig3A_Fig3B.m
  Figure4.tiff            output of create_Fig4.m
LICENSE                   MIT License (code)
```

## Abbreviations

| Abbreviation | Meaning |
|---|---|
| `NA` | stimulation site: nipple–areola complex of the operated breast |
| `MU` | stimulation site: medial upper quadrant of the operated breast |
| `LL` | stimulation site: lateral lower quadrant of the operated breast |
| `CN` | stimulation site: contralateral nipple–areola complex (non-operated breast) |
| `DIEP+` | group with innervated DIEP flap reconstruction |
| `DIEP-` | group with non-innervated DIEP flap reconstruction |
| `Mast` | group with mastectomy without reconstruction |
| DIEP | deep inferior epigastric perforator |
| S1 | primary somatosensory cortex |
| Site cluster | S1 cluster assigned to one stimulation site |
| SE, SEM | standard error (of the mean) |
| 7T fMRI | functional magnetic resonance imaging at 7 Tesla |

## Data

`data/` contains the processed, de-identified group-level summary statistics (mean and standard error per group) that are plotted in the figures, for the S1 site clusters of the four stimulation sites in the two reconstruction groups (`DIEP+`, `DIEP-`). MAT-files are saved in v7.3 (HDF5) format.
`data_Fig3A_Fig3B.mat`
`data_Fig4.mat`

Raw and preprocessed fMRI data cannot be shared publicly: under the medical-ethical approval for this study we are legally restricted from distributing patient-sensitive data. Requests for additional data can be addressed to the corresponding author and will be evaluated under the applicable ethical and legal frameworks.

## Requirements

MATLAB R2023b or later (`piechart` and the named `colororder` palette used for Figure 3B were introduced in R2023b). No toolboxes are required. Tested on MATLAB R2026a.

## Usage

The scripts load their MAT-file by name and save the TIFF to the current folder, so `data/` has to be on the MATLAB path:

```matlab
% from the repository root
addpath(fullfile(pwd,'code'), fullfile(pwd,'data'))
cd figures              % output is written to the current folder
create_Fig3A_Fig3B      % writes Fig3A.tiff and Fig3B.tiff
create_Fig4             % writes Figure4.tiff (starts with clear; clc)
```

## Figure–script map

| Figure | Script | Data | Output | Content |
|---|---|---|---|---|
| Fig. 3A | `create_Fig3A_Fig3B.m` | `data_Fig3A_Fig3B.mat` | `Fig3A.tiff` | Selectivity and normalised activity of the S1 site clusters per stimulation site, `DIEP+` vs `DIEP-` (mean ± SE) |
| Fig. 3B | `create_Fig3A_Fig3B.m` | `data_Fig3A_Fig3B.mat` | `Fig3B.tiff` | Relative size (%) of the S1 site clusters, one pie chart per group |
| Fig. 4 | `create_Fig4.m` | `data_Fig4.mat` | `Figure4.tiff` | Decline of S1 cluster responses from the stimulated site cluster to remote site clusters, one panel per stimulated site, `DIEP+` vs `DIEP-` (mean ± SEM) |

## License and citation

Code: MIT License (see `LICENSE`). Data: CC BY 4.0. Please cite the paper above when using this material.

Contact: Judith Peters, Maastricht University — j.peters at maastrichtuniversity.nl
