#!/bin/bash
radius=3.0
natoms=8
exec=GMIN
# defaults for the three command line arguments are example1, 1, and 10
directory="${1:-example1}" 
seed=${2:-1}
numrand=${3:-10}

mkdir -p $directory
cd $directory
cp ../data.$directory data
rm hits >& /dev/null
count=1 

echo
echo Running GMIN for $natoms Stillinger-Weber Si atoms from $numrand random starting geometries 
echo Random number seeds start from $seed
echo

while [ $count -le $numrand ] ; do
   echo $natoms $radius -$seed > randata
   rancoords # >& /dev/null
   cp newcoords coords
   echo count $count
   $exec >& output
   echo `grep hit output | head -1 | sed -e 's/[a-zA-Z]//g' -e 's/[a-zA-Z]//g' -e 's/\.//' -e 's/>//'` \
        `grep time= output | tail -1 | sed 's/.*time=//'` >> hits
   cp coords coords.$count
   ((count++))
   ((seed++))
done

gminconv2 < hits > temp ; head -1 temp > pdf
echo
echo Mean and standard deviation for global minimum first encounter time
echo
cat pdf

