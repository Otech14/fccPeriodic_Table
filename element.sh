#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

MAIN_MENU () {
  if [[ $1 ]]
  then
    CHECK_INPUT "$1"
  else
    echo "Please provide an element as an argument."
  fi
}

CHECK_INPUT () {
  INPUT_ELEMENT="$1"

  ELEMENT=$($PSQL "
    SELECT e.atomic_number, e.name, e.symbol, t.type,
           p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius
    FROM elements e
    JOIN properties p USING(atomic_number)
    JOIN types t USING(type_id)
    WHERE e.atomic_number::text = '$INPUT_ELEMENT'
       OR e.symbol = '$INPUT_ELEMENT'
       OR e.name = '$INPUT_ELEMENT';
  ")

  if [[ -z $ELEMENT ]]
  then
    echo "I could not find that element in the database."
  else
    LOGOUT_FOUND_ELEMENT "$ELEMENT"
  fi
}

LOGOUT_FOUND_ELEMENT () {
  IFS="|" read ATOMIC_NUMBER NAME SYMBOL TYPE ATOMIC_MASS MELTING BOILING <<< "$1"

  echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
}

MAIN_MENU "$1"