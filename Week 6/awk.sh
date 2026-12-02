#!/bin/bash
# Hezekiah Bernadas
# Accepts 2 inputs and searches throughout the text file. The second input replaces all of the first input in the text.

# Passes bash arguemnts to respective variable names. Replaces all matches on each line then prints.
awk -v patt="$1" -v rep="$2" '{ gsub(patt, rep); print }'
