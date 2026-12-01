#!/bin/bash

set -euo pipefail

if [[ $# -eq 0 ]]; then
  printf '%s\n' 'Please provide an element as an argument.'
  exit 0
fi

result=$(
  psql --username=freecodecamp --dbname=periodic_table --no-psqlrc --quiet --tuples-only --no-align --set=ON_ERROR_STOP=1 --set="lookup=$1" <<'SQL'
SELECT 'The element with atomic number ' || e.atomic_number || ' is ' || e.name || ' (' || e.symbol || '). It''s a ' || t.type || ', with a mass of ' || p.atomic_mass::text || ' amu. ' || e.name || ' has a melting point of ' || p.melting_point_celsius::text || ' celsius and a boiling point of ' || p.boiling_point_celsius::text || ' celsius.'
FROM elements e
JOIN properties p USING (atomic_number)
JOIN types t USING (type_id)
WHERE e.atomic_number::text = :'lookup'
   OR lower(e.symbol) = lower(:'lookup')
   OR lower(e.name) = lower(:'lookup')
SQL
)

if [[ -z "$result" ]]; then
  printf '%s\n' 'I could not find that element in the database.'
else
  printf '%s\n' "$result"
fi
