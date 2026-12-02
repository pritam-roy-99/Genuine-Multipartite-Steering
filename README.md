# Exact Activation Boundaries and Robust Certification of Genuine Multipartite Steering

Pritam Roy  
S. N. Bose National Centre for Basic Sciences, Kolkata, India

Numerical calculations and figure sources accompanying the manuscript.

## Reproduction

From the repository root, install the dependencies and run:

```sh
python -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
bash reproduce.sh
```

This executes the graph-state calculations and publication plotting notebook. For Computer Modern typography install LaTeX, dvipng, type1cm and cm-super. Compiling the protocol diagrams also requires pdfLaTeX, TikZ and the standalone class.

## Numerical results

| Notebook | Results |
|---|---|
| `graph_certification.ipynb` | Structured graph-state certification, local depolarisation thresholds and random graph census for multiple untrusted parties |
| `make_uniform_figures.ipynb` | Activation boundaries, graph resources, noise thresholds, random graph frequencies and finite-shot plots |
| `calculations/graph_checks.ipynb` | Connected graph atlas census |
| `calculations/rank_checks.ipynb` | Fixed-pair, all-pair and full-kernel random graph census |
| `calculations/sparse_checks.ipynb` | Reduced stabiliser sets and dense-graph noise tolerance |
| `calculations/noise_budget.ipynb` | Five-cycle noise thresholds, circuit errors and shot allocations |

To regenerate the original two-site datasets, execute the notebooks in `calculations/` in the order shown in the table. The rank census requires a C++17 compiler and can be computationally expensive. Its generated CSV files are required by the reduced stabiliser search. The plotting notebook uses the historical two-site counts in `data/legacy_rank_counts.csv`, recovered from the original vector figure and sample denominators; the original seeded rank calculation can regenerate the underlying census.

The generalised random graph census uses seed 20261202, 50 graphs per size, n = 8, 10, ..., 20, and k = 1, 2, 3. Confidence intervals are pointwise 95% Wilson intervals. Numerical rank tests are sufficient certification criteria, not necessary conditions for GMS.

## Figures

The plotting notebook generates vector PDF panels with equal axes dimensions and internal legends. Editable sources for the five-cycle and generalised measurement protocols are in `figures/`. Generated datasets, figure exports, notebook checkpoints and execution logs are excluded from version control.

All numerical results are theoretical; no experimental data are used.
