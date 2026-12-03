#!/bin/bash
cd "$( dirname "${BASH_SOURCE[0]}" )"

./.venv/bin/west build blinky
./.venv/bin/west flash

