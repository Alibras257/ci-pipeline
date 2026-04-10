#!/bin/bash

FILE="notes.txt"

if [ -f $FILE ]
then
  echo "File exists - safe to proceed"
else
  echo "File not found - creating it now"
  touch $FILE
  echo "File created"
fi