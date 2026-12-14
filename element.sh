#!/bin/bash


PSQL="psql -X --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [ -z "$1" ]; then
echo "Please provide an element as an argument."
exit 0
fi

if [[ "$1" =~ ^[0-9]+$ ]]; then
CONDITION="elements.atomic_number::numeric = $1"
elif [[ "$1" =~ ^[a-zA-Z]+$ ]]; then
CONDITION="symbol = '$1' OR name = '$1'"
else
echo "I could not find that element in the database."
exit 0
fi

ELEMENT_INFO=$($PSQL "SELECT elements.atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) WHERE $CONDITION")

if [ -z "$ELEMENT_INFO" ]; then
echo "I could not find that element in the database."
else
IFS='|' read -r NUMBER NAME SYMBOL TYPE MASS MELTING BOILING <<< "$ELEMENT_INFO"

echo "The element with atomic number $NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
fi
