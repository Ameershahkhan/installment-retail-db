-- a table representing people. A person can be a customers or a guarantors or both at the same time

CREATE TABLE "people" (
    "id" INTEGER,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "address" TEXT NOT NULL,
    "cnic" TEXT, 
    "phone_number" TEXT NOT NULL,
    -- This will be optional
    "phone_number_2" TEXT,
    PRIMARY KEY("id")
);

-- a table representing customer's(people) accounts

CREATE TABLE "accounts"(
    "id" INTEGER,
    "customer_id" INTEGER,
    "datetime" TEXT NOT NULL DEFAULT CURRENT_DATE,
    "installment_date" TEXT NOT NULL,
    "advance_payment" INTEGER CHECK("advance_payment" >= 0),
    "monthly_installment" INTEGER CHECK("monthly_installment" >= 0),
    PRIMARY KEY("id"),
    FOREIGN KEY("customer_id") REFERENCES "people"("id")
);


-- a junction table representing the guarantees relation between guarantors(people) and customer's("people") accounts

CREATE TABLE "guarantees"(
    "guarantor_id" INTEGER,
    "account_id" INTEGER,
    PRIMARY KEY("guarantor_id", "account_id"),
    FOREIGN KEY("guarantor_id") REFERENCES "people"("id"),
    FOREIGN KEY("account_id") REFERENCES "accounts"("id")
);


-- a table representing the generic info about products

CREATE TABLE "products" (
    "id" INTEGER,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "brand" TEXT NOT NULL,
    "model_number" TEXT NOT NULL,
    PRIMARY KEY("id")
);

-- a table representing the unique info of serialized items such as bikes, mobiles

CREATE TABLE "unit"(
    "id" INTEGER,
    "product_id" INTEGER,
    "engine_number" TEXT UNIQUE,
    "chassis_number" TEXT UNIQUE,
    "imei_1" TEXT UNIQUE,
    "imei_2" TEXT UNIQUE,
    PRIMARY KEY("id"),
    FOREIGN KEY("product_id") REFERENCES "products"("id")
);


-- a junction table representing the products bought by a specific account on installments i.e. installment_sales

CREATE TABLE "installment_sales"(
    "id" INTEGER,
    "account_id" INTEGER,
    "product_id" INTEGER,
    "unit_id" INTEGER,
    "price" INTEGER NOT NULL CHECK("price" > 0),
    "status" TEXT NOT NULL CHECK("status" IN ('on-installment', 'paid-off', 'repossessed', 'returned')),
    PRIMARY KEY("id"),
    FOREIGN KEY("account_id") REFERENCES "accounts"("id"),
    FOREIGN KEY("product_id") REFERENCES "products"("id"),
    FOREIGN KEY("unit_id") REFERENCES "unit"("id")
);


-- a table representing monthly installment transactions of an account

CREATE TABLE "installment_transactions"(
    "id" INTEGER,
    "account_id" INTEGER,
    "amount" INTEGER NOT NULL CHECK("amount" > 0),
    "datetime" TEXT DEFAULT CURRENT_DATE,
    "receiver" TEXT NOT NULL,
    PRIMARY KEY("id"),
    FOREIGN KEY("account_id") REFERENCES "accounts"("id")
);


-- a table representing the cash sales of products bought by customers(no installment-account required for cash sales)

CREATE TABLE "cash_sales"(
    "id" INTEGER,
    "customer_id" INTEGER,
    "product_id" INTEGER,
    "unit_id" INTEGER,
    "price" INTEGER NOT NULL CHECK("price" > 0),
    "datetime" TEXT NOT NULL DEFAULT CURRENT_DATE,
    "receiver" TEXT NOT NULL,
    "status" TEXT NOT NULL CHECK ("status" IN ('paid-off', 'returned')),
    PRIMARY KEY("id"), 
    FOREIGN KEY("customer_id") REFERENCES "people"("id"),
    FOREIGN KEY("product_id") REFERENCES "products"("id"),
    FOREIGN KEY("unit_id") REFERENCES "unit"("id")
);



-- A trigger for verifying guarantee validity (raise error if customer tries to guarantee their own account)
CREATE TRIGGER "verify_guarantee" 
BEFORE INSERT ON "guarantees"
FOR EACH ROW
BEGIN 
    SELECT RAISE(FAIL, "guarantee fails: customer can't guarantee his own account")
    FROM "accounts" 
    WHERE "accounts"."id" = NEW."account_id" AND "accounts"."customer_id" = NEW."guarantor_id";
END;


-- Validates product sales; raises an error if a product with the same serial number already has an "on-installment" status.

CREATE TRIGGER "verify_product_sale"
BEFORE INSERT ON "installment_sales"
FOR EACH ROW 
WHEN NEW."status" = 'on-installment' AND NEW."unit_id" IS NOT NULL
BEGIN
    SELECT RAISE(FAIL, "sale fails: product is already 'on-installment'")
    FROM "installment_sales"
    WHERE "unit_id" = NEW."unit_id" AND "status" = NEW."status";
END;

-- validates product sales; raises an error if a product with the same serial number already has an "on-installment" status when updated from "repossessed" status

CREATE TRIGGER "verify_product_sales_when_updated" 
BEFORE UPDATE ON "installment_sales"
FOR EACH ROW
WHEN NEW."status" = 'on-installment' AND NEW."unit_id" IS NOT NULL
BEGIN 
    SELECT RAISE(FAIL, "sale fails: product is already 'on-installment'")
    FROM "installment_sales"
    WHERE "unit_id" = NEW."unit_id" AND "status" = NEW."status";
END;

-- Create an automatic transaction when an advance payment is received.

CREATE TRIGGER "advance_payment_transactions" 
AFTER INSERT ON "accounts"
FOR EACH ROW 
WHEN NEW."advance_payment" IS NOT NULL AND NEW."advance_payment" > 0
BEGIN
    INSERT INTO "installment_transactions" ("account_id", "amount", "receiver")
    VALUES
    (NEW."id", NEW."advance_payment", "Ali shah");
END;


-- create indexes on the people table first_name and last_name columns

CREATE INDEX "search_people_by_first_name" ON "people" ("first_name");
CREATE INDEX "search_people_by_last_name" ON "people" ("last_name");

-- create indexes on the accounts table

CREATE INDEX "search_account_by_customer_id" ON "accounts" ("customer_id");

-- create index on the guarantees table guarantor_id and 

CREATE INDEX "search_guarantee_by_account_id" ON "guarantees" ("account_id");

-- create an index on the product's table and on the unit table

CREATE INDEX "search_product_by_title" ON "products" ("title");
CREATE INDEX "search_unit_by_product_id" ON "unit" ("product_id");

-- create an index on the transactions table
CREATE INDEX "search_transactions_by_datetime" ON "installment_transactions" ("datetime");
CREATE INDEX "search_transactions_by_account_id" ON "installment_transactions" ("account_id");

-- create indexes on the cash_sales table

CREATE INDEX "search_cash_sales_by_customer_id" ON "cash_sales" ("customer_id");

-- create an index on the installment_sales table

CREATE INDEX "search_installment_sales_by_account_id" ON "installment_sales" ("account_id");


/*
 * View: view_customer_summary
 * Purpose: Provides a unified, simplified view of customer data across multiple tables 
 *          to prevent repetitive joins and subqueries.
 */


CREATE VIEW "view_customer_summary" AS
SELECT "people"."first_name", "people"."last_name", "people"."address","people"."phone_number", "accounts"."id" AS "customer_account_id",
    "accounts"."datetime", "accounts"."advance_payment", "accounts"."monthly_installment", "guarantees"."guarantor_id", "products"."title", "products"."brand", "products"."model_number",
    "installment_sales"."unit_id", "installment_sales"."price", "installment_sales"."status"
FROM "people"
JOIN "accounts" ON "accounts"."customer_id" = "people"."id"
LEFT JOIN "guarantees" ON "guarantees"."account_id" = "accounts"."id" 
JOIN "installment_sales" ON "installment_sales"."account_id" = "accounts"."id"
JOIN "products" ON "installment_sales"."product_id" = "products"."id"
ORDER BY "accounts"."datetime" DESC;


/*
 * View: view_daily_transactions_logs
 * Purpose: Provides a unified, simplified view of customer installment transactions data across multiple tables 
 *          to prevent repetitive joins and subqueries.
 */

CREATE VIEW "view_daily_transaction_logs" AS 
SELECT "people"."first_name", "people"."last_name", "people"."address", "installment_transactions"."account_id", "installment_transactions"."amount",
    "installment_transactions"."datetime", "installment_transactions"."receiver"
FROM "people"
JOIN "accounts" ON "people"."id" = "accounts"."customer_id"
JOIN "installment_transactions" ON "installment_transactions"."account_id"  = "accounts"."id"
ORDER BY "installment_transactions"."datetime" DESC;




/*
 * View: view_cash_sales_summary
 * Purpose: Provides a unified, simplified view of customer cash sales data across multiple tables 
 *          to prevent repetitive joins and subqueries.
 */


CREATE VIEW "view_cash_sales_summary" AS 
SELECT "people"."first_name", "people"."last_name", "people"."address",
    "products"."title", "products"."brand", "products"."model_number","cash_sales"."price", "cash_sales"."datetime",
    "cash_sales"."status", "cash_sales"."datetime", "cash_sales"."unit_id"
FROM "people"
JOIN "cash_sales" ON "people"."id" = "cash_sales"."customer_id"
JOIN "products" ON "products"."id" = "cash_sales"."product_id"
ORDER BY "cash_sales"."datetime" DESC;
