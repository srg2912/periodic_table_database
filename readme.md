# Periodic Table Database

This repository contains a database-driven Bash script that provides information about chemical elements. It was built as part of the freeCodeCamp Relational Database certification.

---

## Features
- **PostgreSQL Database**: A fully normalized database with tables for `elements`, `properties`, and `types`.
- **Bash Scripting**: A script (`element.sh`) that accepts an atomic number, symbol, or name as an argument and queries the database.
- **Relational Integrity**: Uses foreign keys, unique constraints, and NOT NULL constraints to ensure data quality.

---

## Project Structure
- `periodic_table.sql`: A dump of the PostgreSQL database.
- `element.sh`: The main script to query element information.

---

## Getting Started

### Prerequisites
- PostgreSQL
- Bash terminal

### Installation
1. Clone the repository.
2. Rebuild the database using the provided SQL file:
   ```bash
   psql -U postgres < periodic_table.sql
    ```
   
3. Ensure the script has executable permissions:

    ```bash
    chmod +x element.sh
    ```

### Usage

Run the script by providing an element's atomic number, symbol, or name as an argument:

    ```bash
    ./element.sh 1
    ./element.sh H
    ./element.sh Hydrogen
    ```

### Output example:
The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius.

---

## Technologies Used

- `SQL`: PostgreSQL
- `Scripting`: Bash
- `Version Control`: Git
