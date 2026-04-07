-- Rename columns
ALTER TABLE properties RENAME COLUMN weight TO atomic_mass;
ALTER TABLE properties RENAME COLUMN melting_point TO melting_point_celsius;
ALTER TABLE properties RENAME COLUMN boiling_point TO boiling_point_celsius;

-- Set NOT NULL constraints
ALTER TABLE properties ALTER COLUMN melting_point_celsius SET NOT NULL;
ALTER TABLE properties ALTER COLUMN boiling_point_celsius SET NOT NULL;
ALTER TABLE elements ALTER COLUMN symbol SET NOT NULL;
ALTER TABLE elements ALTER COLUMN name SET NOT NULL;

-- Add UNIQUE constraints
ALTER TABLE elements ADD UNIQUE (symbol);
ALTER TABLE elements ADD UNIQUE (name);

-- Set foreign key for atomic_number
ALTER TABLE properties ADD FOREIGN KEY (atomic_number) REFERENCES elements(atomic_number);

-- Create and populate the types table
CREATE TABLE types (
    type_id SERIAL PRIMARY KEY,
    type VARCHAR NOT NULL
);
INSERT INTO types (type) SELECT DISTINCT type FROM properties;

-- Set up type_id in properties
ALTER TABLE properties ADD COLUMN type_id INT;
UPDATE properties SET type_id = types.type_id FROM types WHERE properties.type = types.type;
ALTER TABLE properties ALTER COLUMN type_id SET NOT NULL;
ALTER TABLE properties ADD FOREIGN KEY (type_id) REFERENCES types(type_id);

-- Capitalize the first letter of elements' symbols
UPDATE elements SET symbol = UPPER(LEFT(symbol, 1)) || SUBSTRING(symbol, 2);

-- Fix atomic_mass trailing zeroes
ALTER TABLE properties ALTER COLUMN atomic_mass TYPE DECIMAL;
UPDATE properties SET atomic_mass = TRIM(TRAILING '0' FROM atomic_mass::TEXT)::DECIMAL;

-- Delete the non-existent element (1000)
DELETE FROM properties WHERE atomic_number = 1000;
DELETE FROM elements WHERE atomic_number = 1000;

-- Drop the old type column
ALTER TABLE properties DROP COLUMN type;

-- Add missing elements (Fluorine and Neon)
INSERT INTO elements (atomic_number, symbol, name) VALUES (9, 'F', 'Fluorine'), (10, 'Ne', 'Neon');
INSERT INTO properties (atomic_number, type_id, atomic_mass, melting_point_celsius, boiling_point_celsius) 
VALUES (9, (SELECT type_id FROM types WHERE type = 'nonmetal'), 18.998, -220, -188.1), 
       (10, (SELECT type_id FROM types WHERE type = 'nonmetal'), 20.18, -248.6, -246.1);

\q