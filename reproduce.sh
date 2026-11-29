#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p runs
run_dir="$(mktemp -d "runs/$(date -u +%Y%m%dT%H%M%SZ)-XXXXXX")"
mkdir -p "$run_dir/executed_notebooks"
exec > >(tee "$run_dir/reproduce.log") 2>&1
finish_run() {
  status=$?
  printf 'exit_status=%s\n' "$status" > "$run_dir/status.txt"
  printf 'Run finished with exit status %s. Log and notebooks: %s\n' "$status" "$run_dir"
}
trap finish_run EXIT
printf 'Reproduction run: %s\n' "$run_dir"
run_notebook() {
  printf 'Running notebook: %s\n' "$1"
  jupyter nbconvert --to notebook --execute \
    --ExecutePreprocessor.timeout=-1 \
    --ExecutePreprocessor.kernel_name=python3 \
    --output-dir="$run_dir/executed_notebooks" "$1"
  printf 'PASS: %s\n' "$1"
}
run_notebook graph_checks.ipynb
g++ -O3 -std=c++17 random_checks.cpp -o random_checks
./random_checks
g++ -O3 -std=c++17 all_pair_checks.cpp -o all_pair_checks
./all_pair_checks
run_notebook sparse_checks.ipynb
run_notebook verify_paulis.ipynb
run_notebook verify_exact.ipynb
OPENBLAS_NUM_THREADS=1 run_notebook benchmark_generator.ipynb
run_notebook noise_budget.ipynb
run_notebook make_figures.ipynb
(cd figures && pdflatex -interaction=nonstopmode -halt-on-error protocol.tex)
printf 'PASS: all calculations and figures completed\n'

