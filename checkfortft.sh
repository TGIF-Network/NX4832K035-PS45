#!/bin/sh
############################################################
#  checkfortft.sh: is there a TFT ready to flash?          #
#  VE3RD                                     2019-11-17    #
############################################################
DIR=/home/pi-star/TGIFSpot
FILE=$DIR/NX4832K035.tft

if [ ! -f "$FILE" ]; then
    echo "No TFT File Available to Flash - Try Again"
    exit 0
fi

# gitcopy.sh writes the tag here; TGIFSpot has no .git
tag=$(head -1 "$DIR/tag.txt" 2>/dev/null)
[ -n "$tag" ] || tag="none"
printf '%s\\r Repo Tag: %s\n' "NX4832K035.tft File Found!" "$tag"
