#!/bin/sh
set -e
FOLDERS="$(find . -maxdepth 1 -type d -not -name '.*' | cut -d '/' -f 2-)"
stow $FOLDERS -t $HOME --adopt
sudo stow .root -t / --adopt

#fix for deadlock and other games
sudo sysctl -w vm.max_map_count=16777216
