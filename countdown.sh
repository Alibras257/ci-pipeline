#!/bin/bash

COUNT=10000

while [ $COUNT -gt 0 ]
do
  echo "Deploying in $COUNT seconds..."
  COUNT=$((COUNT - 1))
done
