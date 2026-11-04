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
    PRIMARY KET("id")
 );


-- table representing the Guarantor who guarantees customers 
CREATE TABLE "customers" (
    "id" INTEGER,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "address" TEXT NOT NULL,
    "phone_number_1" TEXT NOT NULL,
    -- This will be optional
    "phone_number_2" TEXT,
    "CNIC" TEXT,
    PRIMARY KET("id")
)

