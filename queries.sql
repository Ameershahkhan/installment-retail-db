-- shopkeeper should be able to create a new account for a customer

-- ======Creating a new account require following inserts====

-- inserting customer details

INSERT INTO "people" ("first_name", "last_name", "address", "cnic", "phone_number", "phone_number_2")
VALUES
('Zahir Shah', 'Khan', 'Lahore, feroz-wala, street no 20', '35459-5959499-2', '0321453333', '0302220202'),
("Ameer Shah", "Khan", 'Lahore, ferozwala, street no 20', '35461-12233333-3', '03290290290', '03210909209');

-- inserting customer's account details

INSERT INTO "accounts" ("customer_id", "installment_date", "advance_payment", "monthly_installment")
VALUES
( 1, '2026-12-23', 21000, 5000),
(2, "2026-12-20", 45000, 13000);

-- inserting account's guarantor details when it's created one

INSERT INTO "guarantees" ("guarantor_id", "account_id")
VALUES 
(2,1);

-- inserting products details upon account creation

INSERT INTO "products" ("title", "description", "brand", "model_number")
VALUES
('Washing Machine', 'Plastic body with 2 tears warranty', 'Indus', '167-p'),
('Motor Cycle', 'Red color', 'Atlas Honda', 'CD-125');

-- inserting serialized item details when bought

INSERT INTO "unit" ("product_id", "engine_number", "chassis_number", "imei_1", "imei_2")
VALUES
(2, 'RPV-37938939', 'YUT-278738782', NULL, NULL);


-- inserting installment sales details

INSERT INTO "installment_sales" ("account_id", "product_id", "unit_id", "price", "status")
VALUES
(1, 1, NULL, 167000, 'on-installment'),
(2, 2, 1, 230000, 'on-installment');



-- a shop-owner should be able to create cash-sale

INSERT INTO "cash_sales" ("customer_id", "product_id", "unit_id", "price", "receiver", "status")
VALUES
(2, 1, NULL, 17000, "Ali Shah", "paid-off");


-- a shop owner should be able to create a customer's monthly installment transactions

INSERT INTO "installment_transactions" ("account_id", "datetime", "amount", "receiver")
VALUES
(1, 2026-12-23, 5000, "Ali shah"),
(1, 2026-12-24, 13000, "Ali shah");


-- sum of installment amount on particular date
SELECT "datetime" , SUM("amount") AS "Total_amount"
FROM "installment_transactions" 
WHERE "datetime" = '2026-12-23';


-- sum of installment amount on a particular month

SELECT "datetime", SUM("amount") AS "total_amount"
FROM "installment_transactions"
WHERE "datetime" BETWEEN '2026-02-01' AND '2026-02-29';

-- sum of installment amount on a particular year

SELECT "datetime", SUM("amount") AS "total_amount"
FROM "installment_transactions" 
WHERE "datetime" BETWEEN '2026-01-01' AND '2026-12-31';


-- sum of payments per month for a particular year
SELECT "datetime",
    SUM("amount") AS "total_amount"
FROM "installment_transactions"
WHERE "datetime" BETWEEN '2026-01-01' AND '2026-12-31'
--   group by month
GROUP BY strftime('%m', "datetime")
ORDER BY "datetime";


-- sum of payments per year
SELECT "datetime", SUM("amount") AS "total_amount" 
FROM "installment_transactions"
WHERE "datetime" BETWEEN '2020-01-01' AND '2026-12-31'
-- group by year
GROUP BY strftime('%y', "datetime")
ORDER BY "datetime";


-- sum of cash sales on a particular month
SELECT "datetime", SUM("price") AS "total_amount"
FROM "cash_sales"
WHERE "datetime" BETWEEN '2026-02-01' AND '2026-02-29';


-- sum of cash sales on a particular day
SELECT "datetime", SUM("price") AS "total_amount"
FROM "cash_sales"
WHERE "datetime" = '2026-02-14';



-- sum of cash sales on a particular year
SELECT "datetime", SUM("price") AS "total_amount"
FROM "cash_sales"
WHERE ("datetime" BETWEEN '2026-01-01' AND '2026-12-31') 
  AND "status" != 'returned';

-- sum of cash sales group by per month for a particular year

SELECT "datetime", SUM("price") AS "total_amount"
FROM "cash_sales"
WHERE ("datetime" BETWEEN '2026-01-01' AND '2026-12-31')
  AND "status" != 'returned'
GROUP BY strftime('%m', "datetime")
ORDER BY "datetime";


-- a shop owner should be able to view a customer all details

SELECT * FROM "view_customer_summary"
WHERE "first_name" = 'Bilal' AND "last_name" = 'Ahmad';

-- a shop owner should be able to view the guarantor of a customer's specific account

SELECT * FROM "people" 
WHERE "id" IN (
    SELECT "guarantor_id" FROM "view_customer_summary"
    WHERE "customer_account_id" = 1 AND ("first_name" = 'Bilal' AND "last_name" = 'Ahmad')
);

-- a shop owner should know the total balance of a customer's specific account

SELECT "first_name", "last_name", "address", "customer_account_id", SUM("price") AS "total_amount", "status"
FROM "view_customer_summary"
WHERE ("first_name" = 'Bilal' AND "last_name" = 'Ahmad')
GROUP BY "customer_account_id" 
ORDER BY "customer_account_id";


-- a shop owner should be able to view the a total paid amount for customer's each account

SELECT "account_id", SUM("amount") AS "total_paid-installments" FROM "installment_transactions"
WHERE "account_id" IN (
  SELECT "id" FROM "accounts" 
  WHERE "customer_id" = (
    SELECT "id" FROM "people" WHERE "first_name" = 'Bilal' and "last_name" = 'Ahmad'
  )
)
GROUP BY "account_id";


-- View active installment balance per account while keeping all accounts visible
WITH "account_total" AS (
  SELECT
    "accounts"."id" AS "id",
    COALESCE(SUM("installment_sales"."price"), 0) AS "total_account_balance"
  FROM "accounts"
  JOIN "installment_sales"
    ON "accounts"."id" = "installment_sales"."account_id"
   AND "installment_sales"."status" = 'on-installment'
  GROUP BY "accounts"."id"
),
"total_paid" AS (
  SELECT
    "accounts"."id" AS "id",
    COALESCE(SUM("installment_transactions"."amount"), 0) AS "total_installment_paid"
  FROM "accounts"
  LEFT JOIN "installment_transactions"
    ON "accounts"."id" = "installment_transactions"."account_id"
  GROUP BY "accounts"."id"
)
SELECT
  "accounts"."id" AS "account_id",
  "account_total"."total_account_balance",
  "total_paid"."total_installment_paid",
  ("account_total"."total_account_balance" - "total_paid"."total_installment_paid") AS "remaining_balance"
FROM "accounts"
JOIN "account_total"
  ON "accounts"."id" = "account_total"."id"
LEFT JOIN "total_paid"
  ON "accounts"."id" = "total_paid"."id";


-- shop owner should be able to update the status of an account when the balance is paid-off

UPDATE "installment_sales" SET "status" = 'paid-off' 
WHERE "account_id" = (
  SELECT "id" FROM "accounts"
  WHERE "customer_id" = (
    SELECT "id" FROM "people"
    WHERE "first_name" = 'Bilal' AND "last_name" = 'Ahmad'
  )
);

