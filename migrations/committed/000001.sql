--! Previous: -
--! Hash: sha1:1d34c97d2e222c6ab6f269ed9651aea0de5a5bca

DROP TABLE IF EXISTS tenants;
DROP TABLE IF EXISTS rentals;

CREATE TABLE rentals (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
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
    email VARCHAR(255),
    password VARCHAR(255),
    age INTEGER,
    rental_id INTEGER REFERENCES rentals(id) ON DELETE CASCADE
);
