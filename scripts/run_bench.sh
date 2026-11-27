#!/bin/bash
source ./setup.sh

# New results go here, apart from the saved results. Set RUN_DIR to change it.
RUN_DIR=${RUN_DIR:-$HOME/research/data/smr/new-run}
mkdir -p "$RUN_DIR"

N=3
NSLOTS=1000000

run_bench(){
    local NTHREADS=$1
    local NREQS=$(( NSLOTS / NTHREADS ))
    local CLIENT_NODE=${lines[0]}
    echo "NSLOTS = $NSLOTS, NTHREADS = $NTHREADS, NREQS = $NREQS"
    for i in $(seq 1 $N); do
        local ID=$((i - 1))
        local M=${lines[$i]}
        run_cmd $M "sudo rm -f perf_*; sudo pkill server; sudo pkill bench; sudo perf record -F 999 -o perf_server_$ID.out ~/smr/bench/server $ID" & #2>node_$i.out &
        #run_cmd $M "sudo rm -f perf_*; sudo pkill server; sudo pkill bench; sudo perf record -g --call-graph dwarf -F 999 -o perf_server_$ID.out ~/smr/bench/server $ID" & #2>node_$i.out &
    done
    #run_cmd $CLIENT_NODE "sudo rm -f perf_*; sudo pkill client; sudo pkill bench; sleep 10; sudo perf record -g --call-graph dwarf -F 999 -o perf_client.out ~/smr/bench/client $NTHREADS $NREQS" 1>"$RUN_DIR/latency_${N}_${NTHREADS}.out" 2>"$RUN_DIR/latency_${N}_${NTHREADS}.csv" &
    run_cmd $CLIENT_NODE "sudo rm -f perf_*; sudo pkill client; sudo pkill bench; sleep 10; sudo perf record -F 999 -o perf_client.out ~/smr/bench/client $NTHREADS $NREQS" 1>"$RUN_DIR/latency_${N}_${NTHREADS}.out" 2>"$RUN_DIR/latency_${N}_${NTHREADS}.csv" &
    pid=$!
    wait $pid
}

build_all

#run_bench 1
#run_bench 10
#run_bench 100
run_bench 1000
