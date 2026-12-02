#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p runs
run_dir="$(mktemp -d "runs/$(date -u +%Y%m%dT%H%M%SZ)-XXXXXX")"
mkdir -p "$run_dir/executed_notebooks"
exec > >(tee "$run_dir/reproduce.log") 2>&1
trap 'status=$?; printf "exit_status=%s\n" "$status" > "$run_dir/status.txt"' EXIT
for notebook in collective_activation.ipynb graph_certification.ipynb make_uniform_figures.ipynb; do
    jupyter nbconvert --to notebook --execute --ExecutePreprocessor.timeout=-1 \
      --ExecutePreprocessor.kernel_name=python3 --output-dir="$run_dir/executed_notebooks" "$notebook"
done
if command -v pdflatex >/dev/null 2>&1; then
    (cd figures && pdflatex -interaction=nonstopmode -halt-on-error protocol.tex && pdflatex -interaction=nonstopmode -halt-on-error collective_protocol.tex)
else
    echo "pdfLaTeX unavailable; TikZ protocol diagrams not compiled."
fi
printf 'Completed: %s\n' "$run_dir"
