#!/bin/bash
source ./setup.sh

N=3
build_all

for i in $(seq 1 $N); do
    ID=$((i - 1))
    M=${lines[$i]}
    echo $M
    run_cmd $M "sudo pkill ~/smr/bench/server; sudo pkill valgrind; valgrind --leak-check=full ~/smr/bench/server $ID" 2>&1 > node_$i.out &
done

CLIENT_NODE=${lines[0]}
run_cmd $M "sudo pkill ~/smr/bench/client; sudo pkill valgrind; sleep 10; valgrind --leak-check=full ~/smr/bench/client 10 10" 2>&1 > client.out &

wait
