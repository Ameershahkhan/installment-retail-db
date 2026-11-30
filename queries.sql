-- shopkeeper should be able to create a new account for a customer

-- ======Creating a new account require following inserts====

-- inserting customer details

INSERT INTO "people" ("first_name", "last_name", "address", "cnin", "phone_number", "phone_number_2")
VALUES
('Zahir Shah', 'Khan', 'Lahore, feroz-wala, street no 20', '35459-5959499-2', '0321453333', '0302220202'),
("Ameer Shah", "Khan", 'Lahore, ferozwala, street no 20', '35461-12233333-3', '03290290290', '03210909209);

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


