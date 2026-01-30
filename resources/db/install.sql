-- Installation script for LocationOffers module
-- Defines tables required for location-based offers
-- SQL intentionally omitted (skeleton only)
CREATE TABLE location_offers (
    id SERIAL PRIMARY KEY,
    offer_name VARCHAR(255) NOT NULL,
    description TEXT,
    latitude DECIMAL(9,6) NOT NULL,
    longitude DECIMAL(9,6) NOT NULL,
    radius INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);