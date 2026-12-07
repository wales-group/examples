#!/bin/bash

let "seed=$1+$2+$3"
echo Setting up GMIN run for Gupta Cu8Ag4Au7
sleep 1
echo
echo Random seed is $1 + $2 + $3 = $seed
sleep 1
echo
echo 19 random coordinates generated 
echo in a sphere radius 4.0
sleep 1
echo
echo Starting GMIN
sleep 1
echo
echo Starting visualisation 
echo
sleep 3

echo 19 4.0 $seed > randata
rancoords # >& /dev/null
cp newcoords coords
~/GMIN.gfortran/GMIN output &
export VMDTITLE=off

xterm -e vmd -size 1024 768 -e refresh2.tcl
