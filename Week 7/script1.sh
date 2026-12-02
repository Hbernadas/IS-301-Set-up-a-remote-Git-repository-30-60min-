#!/bin/bash
# Hezekiah Bernadas
# Accepts an input e.g. a name, and prints each line of a text matching that input.


# Matches the entire word (-w) of the input and automatically prints it.
grep -w "$1"
