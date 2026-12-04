#!/bin/bash
cd "$( dirname "${BASH_SOURCE[0]}" )"

./.venv/bin/west build blinky --board stm32f429i_disc1

# Build the latest project builded
# Can be ambigious if there is multiple projects
# ./.venv/bin/west build

# Generate the Flattened device tree
# gcc -H -E -P -x assembler-with-cpp \
#             -I deps/zephyr/include/ \
#             -I deps/zephyr/dts \
#             -I deps/zephyr/dts/common \
#             -I deps/zephyr/dts/arm \
#             -I deps/modules/hal/stm32/dts/ \
#             -I deps/zephyr/boards deps/zephyr/boards/st/stm32f429i_disc1/stm32f429i_disc1.dts \
#             1>flat.dts 2>includes.txt

./.venv/bin/dts2repl --flatten \
                    --include  "deps/zephyr/include/,deps/zephyr/dts,deps/zephyr/dts/common,deps/zephyr/dts/arm,deps/modules/hal/stm32/dts/" \
                    --output build/stm32f429i_disc1.repl \
                    deps/zephyr/boards/st/stm32f429i_disc1/stm32f429i_disc1.dts 