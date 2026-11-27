#!/bin/bash

source ./setup.sh

N=3
#sed -E -i "s/#define NPEERS \([0-9]+\)/#define NPEERS \($N\)/" ../smr/tests/test_remote_ops.c
build_all

for i in $(seq 0 $(( N - 1))); do
    M=${lines[$i]}
    echo $M
    run_cmd $M "sudo pkill test_remote_ops; ~/smr/tests/test_remote_ops $i" &
done

wait
