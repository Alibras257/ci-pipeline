#!/bin/bash

NUMBER=2

if [ $NUMBER -lt 5 ]     # IF the number is greater than 5
then                     # THEN do this
  echo "less than"         # the action
else                     # OTHERWISE
  echo "Not greater"     # the alternative action
fi                       # END the if statement - fi is just if backwards