# Periodic Table Database

A freeCodeCamp Relational Database Certification project built with **PostgreSQL, Bash, and Git**.

This project stores information about chemical elements in a relational database and includes a Bash script that retrieves element information using its atomic number, symbol, or name.

## Project Overview

The project involves:

- Correcting and normalizing an existing PostgreSQL database.
- Creating relational tables with primary keys, foreign keys, and constraints.
- Updating chemical element records and adding missing elements.
- Developing a Bash script to query the database.
- Using Git for version control.

## Database Structure

The database contains three tables:

| Table | Description |
|---|---|
| `elements` | Stores atomic numbers, element symbols, and names. |
| `properties` | Stores atomic masses, melting points, boiling points, and type references. |
| `types` | Stores the three element categories: metal, metalloid, and nonmetal. |

**Relationships:**

- `properties.atomic_number` references `elements.atomic_number`.
- `properties.type_id` references `types.type_id`.

The database includes the first ten chemical elements, from Hydrogen to Neon.

## Bash Script: element.sh

The executable `element.sh` script accepts an element's atomic number, symbol, or name and retrieves its information from the PostgreSQL database.

### Usage

```bash
./element.sh <atomic_number | symbol | name>
```

Examples:

```bash
./element.sh 1
./element.sh H
./element.sh Hydrogen
./element.sh 9
./element.sh Neon
```

### Example Output

```text
The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius.
```

When no argument is provided:

```text
Please provide an element as an argument.
```

When an element cannot be found:

```text
I could not find that element in the database.
```

## Requirements

- PostgreSQL
- Bash
- Git

The script connects to a local PostgreSQL database named `periodic_table` using the `freecodecamp` database user.

## Database Setup

A database backup is included as `periodic_table.sql`.

To restore the database, run the following command from the repository directory in a Bash terminal:

```bash
psql -U postgres < periodic_table.sql
```

**Note:** The dump includes database recreation commands. Restoring it replaces an existing `periodic_table` database. Make sure you do not need to preserve an existing database before running this command.

## Testing

The project was validated against the freeCodeCamp acceptance tests.

**Test Results: 30 passed, 0 failed.**

Additional manual checks covered:

- Atomic number lookup.
- Element symbol lookup.
- Element name lookup.
- Invalid element input.
- Fluorine and Neon lookups.
- Bash syntax and executable permissions.

## Repository Structure

```text
periodic-table-database/
├── element.sh
├── periodic_table.sql
└── README.md
```

## Technologies

- PostgreSQL — Relational database and SQL queries.
- Bash — Command-line automation and database interaction.
- Git — Version control.

## Project

Part of the [freeCodeCamp Relational Database Certification](https://www.freecodecamp.org/learn/relational-database/).
