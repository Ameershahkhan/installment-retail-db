

-- A junction table representing guarantors giving guarantee of customers

CREATE TABLE "guarantees"(
    "guarantor_id" INTEGER,
    "customer_id" INTEGER,
    PRIMARY KEY("guarantor_id", "customer_id"),
    FOREIGN KEY("guarantor_id") REFERENCES "guarantors"("id"),
    FOREIGN KEY("customer_id") REFERENCES "customers"("id"),
);


