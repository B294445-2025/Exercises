#!/bin/bash

count=0
IFS=$'\t'

while read d1 d2 d3 d4 d5 d6 d7
do
  if [ -z  "${d1}" ]
   then
   echo -e "x\tNo Name"
   else
   if [ "${d1}" = "name" ]
    then
    echo -e "x\tHeader"
    else
    count=$((count+1))
    echo -e  "${count}\t${d1}"
  fi
fi
done < example_people_data.tsv
