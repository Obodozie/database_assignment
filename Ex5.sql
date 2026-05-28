CREATE SCHEMA IF NOT EXISTS joshuadb;
## column-level constraints,

CREATE TABLE IF NOT EXISTS joshuadb.flight_bookings (
    passenger_id BIGSERIAL PRIMARY KEY,
    flight_id BIGINT NOT NULL,
    seat_number VARCHAR (10) NOT NULL,
    class VARCHAR (50) NOT NULL,
    price DECIMAL (10, 2) NOT NULL CHECK (price >= 0),
    booked_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR (20) NOT NULL DEFAULT 'booked',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP 

);

## table-level constraints,

CREATE TABLE IF NOT EXISTS joshuadb.flight_bookings (
    passenger_id BIGSERIAL,
    flight_id BIGINT NOT NULL,
    seat_number VARCHAR (10) NOT NULL,
    class VARCHAR (50) NOT NULL,
    price DECIMAL (10, 2) NOT NULL,
    booked_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR (20) NOT NULL DEFAULT 'booked',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_flight_bookings PRIMARY KEY (passenger_id),
    CONSTRAINT chk_flight_bookings_price CHECK (price >= 0),

    CONSTRAINT unique_flight_booking UNIQUE (flight_id, seat_number),
);


## To my own understanding, the table-level constraint system is better than column level constraint for the following reasons:
1. It allows me to name the constraints myself instead being autonamed by Postgress.
2. It is easier for me to add the unique constraint for multiple colums unlike if I wrote the constraints at the column level.
