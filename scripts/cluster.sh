# Cluster file: single node address on each line
CLUSTER_FILE="cluster.txt"
MACHS=$(cat $CLUSTER_FILE)
mapfile -t lines < $CLUSTER_FILE
NODES=${#lines[@]}
N=$(($NODES-1))
LEADER=${lines[0]}
