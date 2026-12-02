#!/bin/bash
# Hezekiah Bernadas
# Accepts 2 inputs and searches throughout the text file. The second input replaces all of the first input in the text. 

# Extends the regular expression and searches globally for the matched pattern to be replaced.
sed -E "s/$1/$2/g"
