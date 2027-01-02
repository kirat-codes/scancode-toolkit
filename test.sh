#!/usr/bin/env bash
set -euo pipefail
python3 -m venv "$RUNNER_TEMP/test-env"
source "$RUNNER_TEMP/test-env/bin/activate"
python -m pip install -q 'pytest>=8,<9' plugincode
export PYTHONPATH="$PWD/src"
python -m pytest -o addopts='' -q --noconftest tests/licensedcode/test_additional_license_location_provider.py
