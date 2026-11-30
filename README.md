# Exact Activation Boundaries and Robust Certification of Genuine Multipartite Steering

Pritam Roy  
S. N. Bose National Centre for Basic Sciences, Kolkata, India

Numerical calculations and figure sources accompanying the manuscript of the same title.

## Reproduction

The notebooks require the packages in `requirements.txt`; the rank-enumeration programs require a C++17 compiler. Figure generation uses Matplotlib with LaTeX rendering (type1cm, cm-super and dvipng), pdfLaTeX and TikZ.

```sh
python -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
bash reproduce.sh
```

The script runs the calculations in dependency order and writes CSV files and PDF figures locally. Logs and executed notebooks are stored in a separate directory under `runs/`. The all-pair rank tests can be computationally expensive.

## Calculations

| File | Calculation | Manuscript |
|---|---|---|
| `graph_checks.ipynb` | Census of connected nonisomorphic graphs with 3–7 vertices | Appendix F 2, Table VII |
| `random_checks.cpp` | Fixed-pair and all-pair sufficient rank criterion | Fig. 6(b), Appendix F 2 |
| `all_pair_checks.cpp` | All-pair sufficient rank criterion for graphs with 17–24 vertices | Fig. 6(b), Appendix F 2 |
| `full_kernel_checks.cpp` | Trusted-kernel anticommutation mask-rank certificates | Sec. VI, Appendix F 2 |
| `sparse_checks.ipynb` | Reduced trusted stabilizer sets and local depolarization threshold of the 20-vertex example | Sec. VI, Appendix F 3, Table VIII |
| `noise_budget.ipynb` | Noise thresholds, gate/readout models and sufficient shot budgets | Sec. V, Fig. 5, Table VI |
| `make_figures.ipynb` | Vector plots for Figs. 1–3, 5 and 6 | Main text and appendices |
| `figures/protocol.tex` | Preparation, local measurements, estimator and confidence-bound decision rule | Fig. 4 |

## Sampling parameters

| Calculation | Samples | Seed |
|---|---|---|
| Fixed pair | 100 per size, 6–20 vertices | 20261127 |
| All pairs | 100 per size, 6–14 vertices; 20 per size, 15–16 vertices | 20261127 |
| All pairs | 20 per size, 17–20 vertices; 10 per size, 21–24 vertices | 20261128 |
| Reduced trusted-check sets | Up to 3000 candidate subsets, first rank-certified graph at each size | 20261127 |

The full trusted-kernel test uses the same graph ensembles as Proposition 5. It requires rank two for the untrusted adjacency rows and a commutation-mask span of rank `n-3`, as in Lemma 1(i). Fig. 6(b) plots only Proposition 5. Failure of a sufficient certificate does not exclude GMS.

The dense graph in Fig. 2 uses seed 15. Integer shot allocations satisfy strict Hoeffding margins. The shared `YYZXZ` setting uses the attainable score range of `(r1+r2)/2-lambda_star*r1*r2` for the visibility witness.

## Outputs

- `atlas_results.csv`, `atlas_summary.csv`: graph-atlas census.
- `random_graphs.csv`, `random_summary.csv`, `all_pair_extension.csv`: sufficient rank tests.
- `full_kernel_graphs.csv`, `full_kernel_summary.csv`: trusted-kernel certificates.
- `sparse_checks.csv`, `dense_graph_noise.csv`: reduced checks and dense-graph noise threshold.
- `noise_budget.csv`, `noise_thresholds.csv`, `working_point_budgets.csv`: noise tolerances and shot allocations.
- `figures/`: vector PDF figures.
- `runs/`: reproduction logs and executed notebooks.

Adjacency masks and stabilizer labels are decimal representations of binary strings; bit `j` corresponds to vertex `j`. An all-pair flag of `-1` denotes a test that was not performed. The five-cycle visibility threshold and generator-sum bound are derived analytically in the manuscript. No experimental data are used.

## Citation

Please cite *Exact Activation Boundaries and Robust Certification of Genuine Multipartite Steering* (Pritam Roy) and the repository commit used for the calculation.
