#!/bin/bash
cd "$( dirname "${BASH_SOURCE[0]}" )"

./.venv/bin/west build blinky

# Build the latest project builded
# Can be ambigious if there is multiple projects
# ./.venv/bin/west build
