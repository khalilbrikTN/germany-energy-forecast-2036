# Germany's energy consumption, 2027-2036

How much final energy will Germany use each year from 2027 to 2036? We answer with a discrete-time age-class population model, with net migration as external input, and compare two scenarios:

1. **Constant use:** each person keeps using the 2025 amount (2,107.58 kgoe per person).
2. **Efficiency:** energy per person falls by 2% every year.

Project 1 of the course Sustainable Systems Modelling (EMSSE), by Afomia Mulugeta and Mohamed Khalil Brik. All data come from Eurostat.

![Energy in the two scenarios](figures/fig12_energy_scenarios.png)

## Results

| | Value |
|---|---|
| Population on 1 January 2025 | 83.58 million |
| Population on 1 January 2036, without / with migration | 80.25 / 88.11 million |
| Energy in 2036, constant use / -2% per year | 186.09 / 149.01 Mtoe |
| Energy saved 2027-2036 by the efficiency scenario | 222.95 Mtoe (12.2%) |
| Dominant eigenvalue of A (time constant) | 0.993588 (about 155 years) |
| Reachability and observability rank, exact / numerical | 10 / 8 |

Without migration the population shrinks, because fertility is below replacement. Migration more than offsets this, so at constant use energy rises. A 2% yearly cut per person is about four times stronger than the population effect: energy falls while the population grows.

This is a comparison of scenarios, not a prediction. Migration is the most uncertain input.

## Model

The state $x(k) \in \mathbb{R}^{10}$ is the population on 1 January of year $2025+k$, in five age classes (0-14, 15-24, 25-49, 50-64, 65+) for women and men.

$$x(k+1) = A\,x(k) + B\,u(k), \qquad E(k) = C\,x(k) + D\,u(k)$$

* $A$: survival, ageing and births, estimated from Eurostat deaths, births and population 2015-2019
* $u(k)$: net migrants per year (2020-2024 mean, 669,367); $B$: their age and sex profile
* $E(k)$: final energy in year $2025+k$, energy per person times the mean of two January populations

The notebook also covers natural and forced responses, stability and equilibrium, validation on 2020-2024, positivity, reachability, observability, the transfer function, sensitivity and the implications for sustainability.

## Repository

| Path | Content |
|---|---|
| [`Project1_Energy_Germany.ipynb`](Project1_Energy_Germany.ipynb) | The whole project: data download, model, analysis, figures, and the export for the slides |
| [`data/`](data/) | Eurostat CSV files for Germany |
| [`figures/`](figures/) | Figures (PNG) |
| [`results/`](results/) | `forecast.csv` (yearly population and energy), `summary.csv` (key numbers) |
| [`slides/`](slides/) | Beamer presentation ([`main.pdf`](slides/main.pdf)) and the files the notebook generates for it |
| [`docs/`](docs/) | Project brief, speaker script, and an earlier draft of the presentation |

## Reproduce

```bash
pip install -r requirements.txt
jupyter nbconvert --to notebook --execute --inplace Project1_Energy_Germany.ipynb
cd slides && pdflatex main.tex && pdflatex main.tex
```

Set `REFRESH = True` in section 1 of the notebook to download fresh data from the Eurostat API. Every number, table and figure in the slides is written by section 10 of the notebook (`slides/results.tex`, `slides/tab_*.tex`, `slides/figures/`), so edit the notebook, not those files.

## Data

Eurostat, Germany (`geo = DE`): `demo_pjan` (population), `demo_magec` (deaths), `demo_fasec` (births), `demo_frate` (fertility, cross-check), `migr_imm8` and `migr_emi2` (migration), `nrg_ind_esc` (final energy per person), `proj_23np` (EUROPOP2023 projection). Downloaded in December 2026.
