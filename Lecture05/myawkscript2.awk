#!/usr/bin/awk -f
BEGIN {
FS="\t" ;OFS="_" ;
}
{
count++ ;
if($1 != "#")
{
print "currently doing "count  ;
total=total + ($12 * $3)
 }
}
END {
print "The total for "count" lines was "int (total) > "awkoutputfile.txt" ;
print "script run complete." >> "awkoutputfile.txt" ;
print "script run complete."
system("ls -alrt *awk*")
}

