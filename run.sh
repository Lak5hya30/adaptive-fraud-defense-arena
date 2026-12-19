#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

if [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
  cat <<'EOF'
Usage: ./run.sh [--fast | --launch | --help]

By default, rebuild artifacts and documentation, then launch the app.
  --fast      Skip the closed-loop step during the rebuild.
  --launch    Launch the app using existing artifacts without rebuilding.
  -h, --help  Show this help and exit.
EOF
  exit 0
fi

if [ "$1" == "--launch" ]; then
  exec streamlit run app/Home.py
fi

echo "==> Regenerating artifacts (deterministic, seeded)"
python -m src.pipeline "$@"

echo "==> Regenerating README, figures and the walkthrough from those artifacts"
python -m docs.build_docs

echo "==> Launching the prototype at http://localhost:8501 (Demo mode)"
streamlit run app/Home.py
