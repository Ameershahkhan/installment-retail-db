-- a table representing people. A person can be a customers or a guarantors or both at the same time

CREATE TABLE "people" (
    "id" INTEGER,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "address" TEXT NOT NULL,
    "cnic" TEXT, 
    "phone_number" TEXT NOT NULL,
    -- This will be optional
    "phone_number_2" TEXT NOT NULL,
    PRIMARY KEY("id")
);

-- A junction table representing guarantors giving guarantee of customers

CREATE TABLE "guarantees"(
    "guarantor_id" INTEGER,
    "customer_id" INTEGER,
    PRIMARY KEY("guarantor_id", "customer_id"),
    FOREIGN KEY("guarantor_id") REFERENCES "guarantors"("id"),
    FOREIGN KEY("customer_id") REFERENCES "customers"("id"),
);


