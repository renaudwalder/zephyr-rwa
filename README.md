# zephyr-rwa

A small sandbox to use and test Zephyr RTOS and Renode

## Requirements

You need the requirements of the Zephyr project, you can found them in the [Quick Start Guide](https://docs.zephyrproject.org/latest/develop/getting_started/index.html)

To run the simulation test using renode, you need to install it.

You might need the JLink driver if your board is using it. YOu can check that running `lsusb` after connecting your board to the computer.

## Setup the environnement

To setup the entire environnement :

`bash setup.sh`

This setup will:
- Create the python virtual environnement
- Get the Zephyr project and the modules needed (from `manifest/west.yml`)
- Install the correct toolchain
- Get the bts2repl tool from renode

### Venv

After setting up the project, the python virtual environnement is create in the `.venv` folder.

To use the different python tooling run `source .venv/bin/activate

## Build Blinky

To build the blinky project :

`bash build.sh`

This script will:
- Compile the project using west
- Generate the flattened device tree and the repl file to simulate with Renode

## Flash
The default flash is set to be `pyocd`. To flash the board, connect it to your computer and run the west command : `west flash`

## Tests
YOu can run some simple simulation tests. Simply run `bash test.sh`. This script will :
 - run renode using a `.resc` script to automate the process
 - Read the log message
 - Extract some usefull information (Led frequency)

## Current issues
### #1 Simulation timing
The timing of the simulation is very different than the expected one.

I don't know if it is due to a configuration mistake of renode or just the timing that can't be exact as it is simulated.