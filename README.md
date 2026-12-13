# Starting Grid Position and Race Outcomes in Formula 1

**Yu Renhan · COMP2501 course project · 2008–2024 seasons**

How closely is a driver's actual starting grid position associated with their finishing position? I joined three historical race tables in R, calculated outcome rates and circuit-level correlations, and visualised how the results change when the analysis includes drivers without a numeric finishing position.

## Findings

- Across **340 Grands Prix at 37 circuits**, the dataset contains **7,144 driver-race entries**. The **5,903** entries with positive grid numbers and numeric finishing positions have an overall Pearson correlation of **0.752**.
- Pole grid entries won **50.9%** of the time (173/340). The rate rises to **56.0%** (173/309) when the denominator includes only entries with numeric finishing positions.
- Shanghai's grid-to-finish correlation was **0.817** across **13 races**. Mugello's was **0.894**, based on **one race**. The circuit chart shows circuits with at least five races and labels the race count.

![Dot plot comparing four outcome rates for all positive grid positions and for entries with numeric finishing positions only](figures/outcome-rates.png)

| Starting position and outcome | All positive grid positions | Numeric finish only |
| --- | ---: | ---: |
| Pole to win | 50.9% (173/340) | 56.0% (173/309) |
| Top 3 to podium | 65.7% (669/1,018) | 72.0% (669/929) |
| Top 10 to top-10 finish | 75.7% (2,568/3,394) | 86.4% (2,568/2,973) |
| Top 10 to points | 74.6% (2,533/3,394) | 85.2% (2,533/2,973) |

The analysis uses the actual grid position. The rank outcomes use numeric finishing positions, and the points outcome uses recorded race points greater than zero. Grid entries coded as zero are excluded from both rate denominators. Driver ability, car performance and race conditions can affect the observed associations.

[Circuit chart](figures/circuit-correlations.png) · [Full circuit table](results/circuit-correlations.csv) · [R Markdown analysis](analysis.Rmd)

## Reproduce the analysis

Use R 4.1 or newer with Pandoc. RStudio includes Pandoc. Run the commands from the repository root.

```sh
Rscript -e 'install.packages(c("dplyr", "ggplot2", "readr", "rmarkdown"), repos = "https://cloud.r-project.org")'
Rscript scripts/prepare-data.R
Rscript -e 'rmarkdown::render("analysis.Rmd")'
```

Before running data preparation, put the Ergast CSV archive at `data/f1db_csv.zip`. You can also pass the path to an archive or a directory containing `results.csv`, `races.csv` and `circuits.csv` as the script's first argument.

The analysis uses an Ergast Motor Racing Data snapshot covering the full 2024 season. The original project archive has SHA-256 `d8963047b611855162a2e01fbd180b3aee81e1211cc9676195c3364f5f61c418`. A [downloadable Ergast-derived dataset](https://www.kaggle.com/datasets/rohanrao/formula-1-world-championship-1950-2020) provides the same three tables. Compare the generated results with the committed summaries if using a different snapshot.

Data preparation writes a local CSV under `data/`. Rendering rebuilds the figures and aggregate tables and creates `analysis.html`. [Ergast archive documentation](https://dbdmg.polito.it/dbdmg_web/wp-content/uploads/2025/12/Lab9.pdf#page=1)
