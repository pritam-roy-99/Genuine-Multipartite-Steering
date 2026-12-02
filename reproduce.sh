#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p data figures runs
run_dir="$(mktemp -d runs/reproduction-XXXXXX)"
run_notebook() {
    jupyter nbconvert --to notebook --execute --ExecutePreprocessor.timeout=-1 \
        --ExecutePreprocessor.kernel_name=python3 --output-dir="$run_dir" "$1"
}
case "${1:-}" in
    --full)
        run_notebook graph_atlas.ipynb
        run_notebook random_graph_census.ipynb
        run_notebook stabiliser_optimisation.ipynb
        ;;
    "") ;;
    *) echo "Usage: bash reproduce.sh [--full]" >&2; exit 2 ;;
esac
run_notebook multipartite_graph_certification.ipynb
run_notebook noise_and_shot_budget.ipynb
run_notebook five_cycle_assemblage.ipynb
run_notebook plot_figures.ipynb
if command -v pdflatex >/dev/null 2>&1; then
    (cd figures && pdflatex -interaction=nonstopmode -halt-on-error protocol.tex && pdflatex -interaction=nonstopmode -halt-on-error collective_protocol.tex)
else
    echo "pdfLaTeX unavailable; protocol diagrams not compiled."
fi
