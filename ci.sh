#!/usr/bin/env bash
# Local copy of the pipeline: same stages, same order.
set -euo pipefail
. .venv/bin/activate
TAG="shop:$(git rev-parse --short HEAD 2>/dev/null || echo local)"
echo "== lint";  ruff check .
echo "== test";  pytest -q
echo "== build"; docker build -q -t "$TAG" .
echo "== scan";  trivy image --severity HIGH,CRITICAL --ignore-unfixed --exit-code 1 "$TAG"
echo "== staging smoke test"
trap 'docker rm -f shop-staging >/dev/null 2>&1 || true' EXIT
docker run -d --rm --name shop-staging -p 127.0.0.1:8000:8000 "$TAG" >/dev/null
sleep 3
curl -fsS http://localhost:8000/health; echo
echo "PIPELINE OK: $TAG"
