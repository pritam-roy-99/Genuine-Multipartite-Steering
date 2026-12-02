# Earlier specialised calculations

These notebooks retain the original two-untrusted-party results still used in the manuscript. They are not required to regenerate the generalised figures.

From this directory, execute in order:

1. `graph_checks.ipynb` (connected graph census).
2. `rank_checks.ipynb` (original fixed-pair, all-pair and full-kernel rank tests; C++17 compiler required, potentially expensive).
3. `sparse_checks.ipynb` (reduced trusted stabiliser checks).
4. `noise_budget.ipynb` (five-cycle thresholds and shot allocations).

The original C++ sources use the same seeds, trial counts and output formats as the previous revision. The source history is preserved in Git. The current plotting notebook is in the repository root; the obsolete plotting workflow is no longer part of the active tree.
