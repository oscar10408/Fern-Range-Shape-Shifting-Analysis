# Fern Range Shape and Range Shift

This repository studies two related questions using large-scale plant occurrence data derived from iNaturalist observations:

1. **Range shape:** How do fern species differ in the geometry and spatial dispersion of their observed ranges?
2. **Range shift:** Are the observed latitudes of fern species changing over time, and if so, how widespread are those changes?

The project focuses on **Polypodiopsida (ferns)** and combines spatial descriptive statistics, functional summaries of pairwise distances, dimension reduction, and large-scale inference across many species.

## Why this project is interesting

Species ranges are often summarized only by size or by a single centroid. This project takes a richer view. It shows that range structure varies along several dimensions, including concentration, dispersion, and geometric complexity. It also studies whether those ranges appear to move over time, using species-specific regressions and cross-species inference.

Because iNaturalist is a citizen-science platform, the data are large and information-rich, but also observational and potentially biased. That makes this project a good example of statistically careful analysis on messy real-world spatial data.

## Project highlights

- analyzed hundreds of fern species using large-scale occurrence data
- summarized species ranges using circular variance, pairwise-distance eCDFs, and correlation dimension
- used PCA to compare shape patterns across species
- estimated species-specific latitude trends since 2015
- used z-score calibration and local FDR ideas to study widespread evidence of range movement
- paired statistical analysis with maps and interpretable visual summaries

## Data

The analysis uses iNaturalist-derived plant occurrence records filtered to the fern class **Polypodiopsida**. Each observation includes:

- scientific name
- latitude and longitude
- event date
- taxonomic class

The original project also considered Pinopsida, but the main report and findings here focus on ferns.

## Methods

### 1. Range shape analysis

The range shape workflow treats each species as a spatial point cloud and compares species using several summaries:

- circular variance of longitude
- empirical quantiles and eCDFs of pairwise distances
- correlation dimension as a measure of geometric complexity
- PCA on functional range summaries

These methods show that species ranges differ in ways that are not captured by a single notion of range size.

### 2. Range shift analysis

To study temporal change, the project models latitude as a function of time for each species using observations since 2015.

Main components include:
- species-specific regressions for latitude on time
- longitude-based controls for spatial structure
- z-score style calibration across species
- local FDR style summaries for large-scale inference
- a multilevel extension to study slope variability across species

## Selected figures

### Pairwise-distance eCDFs reveal differences in range geometry

These empirical CDF summaries show that species can have very different spatial structures even when a simple range-size summary would miss those differences.

![Pairwise-distance eCDFs](figures/Paireise-distance%20eCDF.png)

### Correlation dimension captures geometric complexity

Correlation dimension helps distinguish species with more localized or constrained ranges from those that fill space more broadly.

<p float="left">
  <img src="figures/cor-dim.png" alt="Correlation dimension" width="48%" />
  <img src="figures/histogram%20cor-dim.png" alt="Histogram of correlation dimensions" width="48%" />
</p>

### PCA summarizes major range-shape variation across species

The PCA view provides a lower-dimensional representation of the functional distance summaries.

![PCA of range summaries](figures/PCA.png)

### Evidence for temporal latitude shifts across species

The figures below summarize the large-scale inference component of the project, showing that many species exhibit non-null temporal patterns in observed latitude.

<p float="left">
  <img src="figures/daily%20slope%20hist.png" alt="Histogram of daily slopes" width="48%" />
  <img src="figures/daily%20slope%20quantile.png" alt="Quantile plot of daily slope z-scores" width="48%" />
</p>

### Geographic pattern of temporal signals

This visualization links species-level evidence for temporal change to mean latitude, helping show that the detected shifts are not all in the same direction or geographic regime.

![Mean latitude vs z-score](figures/z_mean_lat.png)

## Main takeaways

- fern species differ substantially in the geometry of their observed ranges
- range heterogeneity cannot be reduced to a single summary like geographic spread or centroid
- many species show statistically detectable temporal changes in observed latitude since 2015
- the direction of change is not uniformly poleward, suggesting a more nuanced picture than a one-direction climate-shift narrative
- observational bias remains an important limitation when interpreting occurrence data from citizen-science platforms

## Repository structure

```text
fern_range_repo_package/
├── analysis/
│   ├── largescale.ipynb
│   ├── largescale.Rmd
│   ├── multilevel.Rmd
│   ├── range_shape.ipynb
│   └── range_shape.Rmd
├── docs/
│   ├── largescale.pdf
│   ├── range_shape.pdf
│   └── report.pdf
├── figures/
│   ├── cor-dim map.png
│   ├── cor-dim.png
│   ├── daily slope hist.png
│   ├── daily slope quantile.png
│   ├── histogram cor-dim.png
│   ├── Paireise-distance eCDF.png
│   ├── PCA.png
│   └── z_mean_lat.png
├── scripts/
│   └── select.jl
├── data/
│   └── README.md
└── Project.toml
```

## Reproducibility

### R analysis

Open the `.Rmd` files in `analysis/` and place the required plant occurrence subsets in `data/`.

Expected filenames:
- `data/Plantae_Pinopsida.csv`
- `data/Plantae_Polypodiopsida.csv`

### Optional Julia preprocessing

If you start from a larger observations table, you can rebuild the class-specific subset using:

```bash
julia scripts/select.jl observations.csv.gz Polypodiopsida data/Plantae_Polypodiopsida.csv
```

## Notes

- The original project was created in a course setting and reorganized here into a cleaner public-facing repository.
- Full raw occurrence tables are not committed because of size constraints.
- The included report and figures provide the clearest overview of the project narrative and findings.

## Possible next improvements

- add a small reproducible sample dataset for fast demos
- refactor the analysis into reusable functions or scripts
- create an HTML dashboard or notebook summary for non-technical readers
- compare fern results more explicitly against another plant class

## Author

**Hao-Chun Shih**
