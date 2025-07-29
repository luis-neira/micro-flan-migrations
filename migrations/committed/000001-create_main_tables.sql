--! Previous: -
--! Hash: sha1:21962fa3bd295e4cd03998aa2126321615c27d78
--! Message: create_main_tables

DROP TABLE IF EXISTS tenants;
DROP TABLE IF EXISTS rentals;

CREATE TABLE rentals (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) UNIQUE,
    location VARCHAR(255),
    price INTEGER,
    bedrooms INTEGER,
    bathrooms INTEGER,
    property_type VARCHAR(255),
    description TEXT,
    image VARCHAR(255)
);

CREATE TABLE tenants (
    id SERIAL PRIMARY KEY,
    firstname VARCHAR(255),
    lastname VARCHAR(255),
    email VARCHAR(255) UNIQUE,
    password VARCHAR(255),
    age INTEGER,
    rental_id INTEGER REFERENCES rentals(id) ON DELETE CASCADE
);
