N=3

sed -E -i "s/#define NPEERS \([0-9]+\)/#define NPEERS \($N\)/" smr/tests/test_remote_ops.c
