#!/bin/bash

# xterm -bg white -fg black -fn -misc-fixed-medium-r-normal--20-200-75-75-c-100-iso10646-1 -geometry 101x37+0+0

module load vmd

echo $1 $2 $3

# gnome-terminal --title="Basin-Hopping Demonstration for LJ150" --window-with-profile=demo --working-directory=/home/wales/mysync/gmin/demo/LJ150 --maximize -- /home/wales/mysync/gmin/demo/LJ150/rundemo.sh $1 $2 $3
/home/wales/mysync/gmin/demo/LJ150/rundemo.sh $1 $2 $3

