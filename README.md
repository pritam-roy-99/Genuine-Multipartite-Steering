# Exact Activation Boundaries and Robust Certification of Genuine Multipartite Steering

Pritam Roy  
S. N. Bose National Centre for Basic Sciences, Kolkata, India

Numerical calculations and figure sources accompanying the manuscript.

## Reproduction

Python 3.11 or newer is recommended. Install the dependencies and execute the three current notebooks in order from the repository root:

```sh
python -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
bash reproduce.sh
```

LaTeX, dvipng, type1cm and cm-super are needed for the original Computer Modern typography. The two protocol diagrams also require pdfLaTeX, TikZ and the standalone class. Without LaTeX, the quantitative plots use Matplotlib's mathtext fallback. Executed notebooks and logs are saved in `runs/`; generated CSV files and PDFs are not tracked.

## Current calculations

| Notebook | Calculation |
|---|---|
| `collective_activation.ipynb` | Exact rational parity-coupling and noise-concentration tests |
| `graph_certification.ipynb` | Triangular-tree and seven-cycle stabiliser checks, local-noise tolerances, fixed and all-subset random graph tests |
| `make_uniform_figures.ipynb` | Current manuscript figures: activation, resources, rank criterion, five-cycle noise and visibility, general noise, gate budget and randomised shot budget |
| `refresh_bibliography.ipynb` | Optional online retrieval of journal/DOI BibTeX records |

The current publication plates use 3.6 × 3.3-inch panel canvases, 2.55 × 2.35-inch axes, internal legends and vector PDF output. The two editable TikZ protocol sources are in `figures/`.

The two calculation notebooks generate `data/parity_tests.csv`, `data/structured_graphs.csv` and `data/random_subsets.csv`. The random graph census uses seed 20261202, 50 graphs for each n = 8, 10, ..., 20 and k = 1, 2, 3, with pointwise 95% Wilson intervals. Each graph is tested for each of the three trust sizes. The structured-family tests include all inequivalent trusted cuts of the specified path and star graphs.

## Earlier specialised calculations

The `legacy/` directory retains the original graph atlas census, noise budgets, reduced stabiliser checks and original seeded two-site rank calculations. The C++17 rank programs are embedded verbatim in a notebook and are compiled only in a temporary directory. The main workflow uses the historical counts in `data/legacy_rank_counts.csv`; those counts were recovered from the original manuscript's vector figure and stated sample denominators, not from archived raw trial data. Run the legacy notebooks to independently regenerate the specialised datasets.

## Bibliography

`references/GMS_References.bib` preserves all 98 citation keys. `references/GMS_citation_audit.csv` records per-entry provenance. The supplied database includes direct publisher exports and reconstructed or metadata-verified entries; it is not a complete set of literal publisher exports. The optional refresh notebook writes a separate database and report without replacing the supplied files.

## Scope

The collective activation boundary applies to the stated orthogonal unbiased binary block measurement model. Graph-state certificates test sufficient criteria; failure of a numerical criterion does not exclude GMS. The sharp five-cycle global white-noise transition is distinguished from sufficient thresholds for other states and noise models. Finite-shot bounds assume independent trials at the specified margins. No experimental data are used.

## Citation

Please cite the manuscript and the Git commit used to reproduce the calculations.
