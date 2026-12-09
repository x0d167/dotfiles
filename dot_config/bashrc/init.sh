#!/usr/bin/env bash

# init.sh

# Exit early if not interactive
if [[ $- == *i* ]]; then
    export iatest=1
else
    export iatest=0
fi
