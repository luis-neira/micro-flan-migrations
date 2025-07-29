--! Previous: sha1:21962fa3bd295e4cd03998aa2126321615c27d78
--! Hash: sha1:695da430dd64abb0761b3d0833b1d496025a92f7
--! Message: seed_main_tables

INSERT INTO
    rentals (
        title,
        location,
        price,
        bedrooms,
        bathrooms,
        property_type,
        description,
        image
    )
VALUES
    (
        'Luxury Studio Apartment',
        'New York, NY',
        2500,
        1,
        1,
        'apartment',
        'A beautiful and spacious studio apartment with high-end finishes. The building amenities include a gym, pool, and rooftop lounge.',
        'https://images.unsplash.com/photo-1729053809347-c27ce1269bc3'
    ),
    (
        'Cozy 2 Bedroom House',
        'Los Angeles, CA',
        1500,
        2,
        1,
        'house',
        'A charming and comfortable 2 bedroom house with a lovely backyard. The property is located in a quiet neighborhood with easy access to shopping and dining.',
        'https://images.unsplash.com/photo-1654024439475-c12d4c218582'
    ),
    (
        'Stylish 1 Bedroom Condo',
        'Chicago, IL',
        2000,
        1,
        1,
        'apartment',
        'A sleek and stylish 1 bedroom condo in the heart of downtown Chicago. The building amenities include a 24-hour doorman and a fitness center.',
        'https://images.unsplash.com/photo-1639967516473-a084068146e0'
    ),
    (
        'Large 3 Bedroom House',
        'Miami, FL',
        3500,
        3,
        2,
        'house',
        'A spacious and bright 3 bedroom house with a fully-equipped kitchen. The property features a big backyard and a garage.',
        'https://images.unsplash.com/photo-1592183664157-cfc9a2562e12'
    ),
    (
        'Comfortable 2 Bedroom Flat',
        'London, UK',
        1200,
        2,
        1,
        'apartment',
        'A cozy and well-appointed 2 bedroom flat in a prime location of London. The building amenities include a lift and a cleaning service.',
        'https://images.unsplash.com/photo-1524061614234-8449637d36ce'
    )
ON CONFLICT (title) DO NOTHING;

INSERT INTO
    tenants (
        firstname,
        lastname,
        email,
        password,
        age,
        rental_id
    )
VALUES
    (
        'John',
        'Doe',
        'john.doe@email.com',
        'azerty',
        42,
        2
    ),
    (
        'Justin',
        'Thompson',
        'justinthompson@email.com',
        '1234',
        35,
        1
    ),
    (
        'Laura',
        'Thompson',
        'laura.thompson@email.com',
        'iL0v3w3m4tch',
        31,
        1
    ),
    (
        'David',
        'Fitzgerald',
        'fitzgerald.david@email.com',
        'password',
        21,
        3
    )
ON CONFLICT (email) DO NOTHING;
