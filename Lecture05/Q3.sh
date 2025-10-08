#!/bin/bash

count=0
IFS=$'\t'

while read name email city birthday_day birthday_month birthday_year country
do
  if [ "$birthday_month" == "10" ]
  then
    count=$((count+1))
    echo -e "${count}\t${birthday_month}\t${country}"
  fi
done < example_people_data.tsv

