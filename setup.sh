#!/bin/bash
cd "$( dirname "${BASH_SOURCE[0]}" )"

python3 -m venv --clear .venv
./.venv/bin/pip install west
./.venv/bin/west init -l manifest/west.yml
./.venv/bin/pip install -r deps/zephyr/scripts/requirements.txt
./.venv/bin/west sdk install --gnu-toolchains arm-zephyr-eabi

