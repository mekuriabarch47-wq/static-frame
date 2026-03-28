# Developer setup and tests

This file is for running **static-frame** from an existing checkout (for example in a Codespace or CI workspace). It does not describe cloning the repository.

## Requirements

- Python 3.12 (other 3.x versions may work; use the matching `requirements-test-3_*.txt` file if you change Python).

## Install

```bash
python3 -m pip install --upgrade pip
python3 -m pip install -r requirements-test-3_12.txt
python3 -m pip install -e .
python3 -m pip install invoke