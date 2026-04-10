#!/bin/bash

for WEEK in week1 week2 week3 week4 week5 week6 week7 week8
do
  mkdir -p $WEEK
  echo "Created folder: $WEEK"
done

echo "All folders created"