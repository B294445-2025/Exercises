#!/bin/bash

count=0
while read name email city birthday_day birthday_month birthday_year country
 do
 count=$((count=++))
 echo "$ {count} \t$ {country}"
done


