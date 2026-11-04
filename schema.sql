-- table representing customers buying products from shop
 CREATE TABLE "customers" (
    "id" INTEGER,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "address" TEXT NOT NULL,
    "phone_number_1" TEXT NOT NULL,
    -- This will be optional
    "phone_number_2" TEXT,
    "CNIC" TEXT,
    PRIMARY KEY("id")
 );

-- table representing the Guarantor who guarantees customers buying products from shop
CREATE TABLE "guarantors" (
    "id" INTEGER,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "address" TEXT NOT NULL,
    "phone_number_1" TEXT NOT NULL,
    -- This will be optional
    "phone_number_2" TEXT,
    "CNIC" TEXT,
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


