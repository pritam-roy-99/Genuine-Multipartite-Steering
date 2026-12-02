# Exact Activation Boundaries and Robust Certification of Genuine Multipartite Steering

Pritam Roy  
S. N. Bose National Centre for Basic Sciences, Kolkata, India

Numerical results and figure-generation codes accompanying the manuscript.

## Requirements

Python 3.11 or later. Install the packages with

```bash
python -m pip install -r requirements.txt
```

The two-site census requires a C++17 compiler (`g++`). The native C++ sources are in [`cpp/`](cpp/); `random_graph_census.ipynb` compiles and runs them without duplicating their source. LaTeX, dvipng, type1cm and cm-super are required for Computer Modern plot typography; the protocol figures also require TikZ and the standalone class.

## Notebooks

| Notebook | Results |
|---|---|
| [graph_atlas.ipynb](graph_atlas.ipynb) | Connected graph census and Pauli-frame certification |
| [random_graph_census.ipynb](random_graph_census.ipynb) | Two-site fixed-pair, all-pair and full-kernel census |
| [stabiliser_optimisation.ipynb](stabiliser_optimisation.ipynb) | Reduced trusted stabiliser sets and dense-graph noise thresholds |
| [multipartite_graph_certification.ipynb](multipartite_graph_certification.ipynb) | Structured graph states, local depolarisation and random graph census for multiple untrusted parties |
| [noise_and_shot_budget.ipynb](noise_and_shot_budget.ipynb) | Five-cycle noise thresholds, gate errors and finite-shot budgets |
| [five_cycle_assemblage.ipynb](five_cycle_assemblage.ipynb) | Full five-cycle assemblage, exact global-white-noise boundary at unequal sharpnesses and attainable projected-score envelope |
| [plot_figures.ipynb](plot_figures.ipynb) | Publication figures |

Run the notebooks from the repository root. Execute the two-site census before the stabiliser optimisation notebook; execute the multipartite graph notebook before plotting. CSV results are written to `data/` and vector figures to `figures/`.

To reproduce the figures and multipartite results:

```bash
bash reproduce.sh
```

To run all calculations, including the computationally intensive two-site census:

```bash
bash reproduce.sh --full
```

The supplied `data/two_site_rank_counts.csv` contains the historical census counts recovered from the original vector figure and reported sample sizes. The seeded two-site census notebook independently generates the underlying trial datasets. When these CSVs are present, the plotting notebook checks all counts against the supplied table and uses the regenerated values. The multipartite census uses seed 20261202, 50 graphs per size (n = 8, 10, ..., 20), and k = 1, 2, 3. Confidence intervals are pointwise 95% Wilson intervals. The rank criteria are sufficient, not necessary, for certification. `data/single_site_activation.csv` records the exact connectivity control for single-site activation on the same draws. The five-cycle global-white-noise boundary is exact for the stated adjacent X,Y measurement pairs; local and circuit-noise thresholds are sufficient witness thresholds. The plotting notebook supports Mathtext when LaTeX is unavailable.

## C++ census programs

- [random_checks.cpp](cpp/random_checks.cpp): fixed-pair and all-pair rank criterion census.
- [all_pair_checks.cpp](cpp/all_pair_checks.cpp): extended all-pair census through 24 vertices.
- [full_kernel_checks.cpp](cpp/full_kernel_checks.cpp): full trusted-kernel commutation criterion.

For example, from the repository root, an individual program can be run with

```bash
mkdir -p data
g++ -O3 -std=c++17 cpp/random_checks.cpp -o /tmp/gms_random_checks
(cd data && /tmp/gms_random_checks)
```

All data are numerical or analytical; no experimental measurements are used.
