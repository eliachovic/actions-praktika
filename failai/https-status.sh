#!/usr/bin/env bash

if [[ "$1" ==  200 ]]; then
 echo "Patikra pavyko"
else
 echo "Patykra klaidinga"
 exit 1
fi 

