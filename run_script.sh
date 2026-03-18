#!/bin/bash

echo 3 > /proc/sys/vm/drop_caches

mpirun -np 192 -genv OMP_NUM_THREADS=1 ./pw.x < qe.in | tee run.log
