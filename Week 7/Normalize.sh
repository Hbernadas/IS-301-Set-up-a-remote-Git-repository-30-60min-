#!/bin/bash
# Hezekiah Bernadas
# IS 301 - Automate data normalization—part 3
#
# This script converts semi-structured text scraped from a website into CSV records.

# Printing column titles
echo "Pizzeria,City,Rank #,Tied Ranking"

# Prints the contents of the text file and passes it to grep to keep the lines that only contain "(" then it passes the result to a loop.
cat "$1" |
grep '(' |

# WHILE loop that reads each line of the text.
while IFS= read line; do

	# IF statement to check for a tie BEFORE removing the words "tied for" then decides the "Tied Ranking" column entry.
	if [[ "$line" == *"tied for"* ]]; then tied="yes"; else tied="no"; fi

	# Removes unecessary spaces, characters, and strings, and makes the output CSV compatible.
	line=$( sed 's/^ *//' <<<"$line" )
	line=$( sed 's/ (/,/' <<<"$line" )
	line=$( sed 's/)//' <<<"$line" )
	line=$( sed 's/tied for //' <<<"$line" )
	line=$( sed 's/Washington, D.C./Washington D.C./' <<<"$line" )
	line=$( sed 's/, /,/g' <<<"$line" )

	# Prints final output of the line with the "Tied Ranking" entry.
	echo "$line,$tied"
done
