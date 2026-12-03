#!/bin/bash
cd "$( dirname "${BASH_SOURCE[0]}" )"

renode test/blinky.resc --console

CountLedOff=$(cat test/logs/stm32f429i_blinky.log  | grep "greenled3.*False" -c)
CountLedOn=$(cat test/logs/stm32f429i_blinky.log  | grep "greenled3.*True" -c)

StartTime=$(cat test/logs/stm32f429i_blinky.log  | grep "greenled3" -m 1 | grep -oE "[0-9]{2}:[0-9]{2}:[0-9]{2}\.[0-9]{4}")
StopTime=$( tac test/logs/stm32f429i_blinky.log  | grep "greenled3" -m 1  | grep -oE "[0-9]{2}:[0-9]{2}:[0-9]{2}\.[0-9]{4}")


start_sec=$(date -d "$StartTime" +%s%3N)
end_sec=$(date -d "$StopTime" +%s%3N)

elapsed=$(( end_sec - start_sec ))

freq=$(echo "scale=2;500 * ($CountLedOn + $CountLedOff) / $elapsed" | bc -l)
period=$( echo "$elapsed / ($CountLedOn + $CountLedOff)" | bc)

echo "It turn off $CountLedOff time"
echo "It turn on $CountLedOn time"
echo "It runs in $elapsed ms"
echo "the frequency is around $freq Hz"
echo "the Period is around $period ms"