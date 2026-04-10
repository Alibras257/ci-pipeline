#!/bin/bash

CURRENT_DATE=$(date)
CURRENT_USER=$(whoami)
CURRENT_DIR=$(pwd)
LIST_OF_FILES=$(ls -l)

echo "Report Generated: $CURRENT_DATE"
echo "By User: $CURRENT_USER"
echo "From Directory: $CURRENT_DIR"
echo "Files in Directory:"
echo "$LIST_OF_FILES"