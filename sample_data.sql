INSERT INTO "people" ("id", "first_name", "last_name", "address", "cnic", "phone_number", "phone_number_2") VALUES
(1, 'Bilal', 'Ahmad', 'House 14, Street 3, Shadbagh, Lahore', '35202-1122334-1', '0300-4112233', '0321-4112233'),
(2, 'Tariq', 'Mahmood', 'Plot 8, Block B, Township, Lahore', '35201-2233445-3', '0301-5223344', NULL),
(3, 'Kamran', 'Shah', 'Street 9, Mughalpura, Lahore', '35202-3344556-5', '0333-6334455', '0302-6334455'),
(4, 'Usman', 'Raza', 'House 22, Model Town, Lahore', '35201-4455667-7', '0304-7445566', NULL),
(5, 'Zain', 'Tariq', 'Block C, Gulberg III, Lahore', '35202-5566778-9', '0312-8556677', '0300-8556677'),
(6, 'Hamza', 'Javed', 'Street 4, Shahdara, Lahore', NULL, '0322-9667788', NULL),
(7, 'Nadeem', 'Akhtar', 'House 5, Ichhra, Lahore', '35201-6677889-1', '0305-1077889', '0331-1077889'),
(8, 'Salman', 'Farooq', 'Street 12, Baghbanpura, Lahore', '35202-7788990-3', '0306-2188990', NULL),
(9, 'Danish', 'Malik', 'Plot 19, Johar Town, Lahore', '35201-8899001-5', '0307-3299001', '0323-3299001'),
(10, 'Kashif', 'butt', 'House 31, Ferozewala, Punjab', NULL, '0308-4300112', NULL);


INSERT INTO "products" ("id", "title", "description", "brand", "model_number") VALUES
(1, '70cc Motorcycle', 'Standard commuter motorcycle', 'Atlas Honda', 'CD-70-2026'),
(2, '125cc Motorcycle', 'Heavy commuter motorcycle', 'Atlas Honda', 'CG-125-2026'),
(3, 'Smartphone 8GB/256GB', '5G Android smartphone', 'Samsung', 'SM-A256'),
(4, 'Smartphone 6GB/128GB', '4G Android smartphone', 'Redmi', '13C-128'),
(5, 'Ceiling Fan', 'Copper winding 56-inch ceiling fan', 'Pak Fan', 'PF-56-Deluxe'),
(6, 'Room Air Cooler', 'Heavy-duty plastic body air cooler', 'Super Asia', 'ECM-4500'),
(7, 'Semi-Automatic Washing Machine', 'Twin tub washing machine', 'Dawlance', 'DWM-7500'),
(8, '32-inch LED TV', 'Full HD smart LED television', 'TCL', '32S5400'),
(9, 'Pedestal Fan', 'High-speed pedestal fan', 'Royal', 'RF-18-Pro'),
(10, 'Microwave Oven', 'Solo countertop microwave oven', 'Haier', 'HMN-2070');


INSERT INTO "unit" ("id", "product_id", "engine_number", "chassis_number", "imei_1", "imei_2") VALUES
(1, 1, 'ENG-CD70-9001', 'CHS-CD70-9001', NULL, NULL),
(2, 1, 'ENG-CD70-9002', 'CHS-CD70-9002', NULL, NULL),
(3, 1, 'ENG-CD70-9003', 'CHS-CD70-9003', NULL, NULL),
(4, 2, 'ENG-CG125-4001', 'CHS-CG125-4001', NULL, NULL),
(5, 2, 'ENG-CG125-4002', 'CHS-CG125-4002', NULL, NULL),
(6, 3, NULL, NULL, '351111001111001', '351111001111002'),
(7, 3, NULL, NULL, '351111001111003', '351111001111004'),
(8, 3, NULL, NULL, '351111001111005', '351111001111006'),
(9, 4, NULL, NULL, '862222002222001', '862222002222002'),
(10, 4, NULL, NULL, '862222002222003', '862222002222004');


INSERT INTO "accounts" ("id", "customer_id", "datetime", "installment_date", "advance_payment", "monthly_installment") VALUES
(1, 1, '2026-01-10', '2026-02-10', 35000, 12000),
(2, 2, '2026-01-15', '2026-02-15', 20000, 8500),
(3, 3, '2026-02-01', '2026-03-01', 60000, 18000),
(4, 4, '2026-02-12', '2026-03-12', 15000, 6000),
(5, 5, '2026-03-05', '2026-04-05', 10000, 4500),
(6, 1, '2026-04-02', '2026-05-02', 12000, 5000),
(7, 7, '2026-04-18', '2026-05-18', 25000, 9000),
(8, 8, '2026-05-07', '2026-06-07', 0, 5500),
(9, 9, '2026-06-11', '2026-07-11', 40000, 15000),
(10, 2, '2026-07-20', '2026-08-20', 18000, 7500);


INSERT INTO "guarantees" ("guarantor_id", "account_id") VALUES
(2, 1),
(3, 1),
(1, 2),
(4, 3),
(5, 3),
(6, 4),
(7, 5),
(8, 6),
(9, 7),
(10, 8),
(1, 9),
(3, 10);


INSERT INTO "installment_sales" ("id", "account_id", "product_id", "unit_id", "price", "status") VALUES
(1, 1, 1, 1, 165000, 'repossessed'),
(2, 2, 3, 6, 95000, 'on-installment'),
(3, 3, 2, 4, 245000, 'on-installment'),
(4, 4, 5, NULL, 18000, 'paid-off'),
(5, 5, 6, NULL, 36000, 'on-installment'),
(6, 6, 4, 9, 48000, 'on-installment'),
(7, 7, 7, NULL, 72000, 'on-installment'),
(8, 8, 9, NULL, 16500, 'returned'),
(9, 9, 2, 5, 245000, 'on-installment'),
(10, 10, 1, 1, 158000, 'on-installment');


INSERT INTO "installment_transactions" ("id", "account_id", "amount", "datetime", "receiver") VALUES
(1, 1, 12000, '2026-02-10', 'Ali Shah'),
(2, 1, 12000, '2026-03-11', 'Ali Shah'),
(3, 2, 8500, '2026-02-15', 'Ameer Shah'),
(4, 2, 8500, '2026-03-16', 'Ali Shah'),
(5, 3, 18000, '2026-03-01', 'Ameer Shah'),
(6, 4, 18000, '2026-03-12', 'Ali Shah'),
(7, 5, 4500, '2026-04-05', 'Ameer Shah'),
(8, 6, 5000, '2026-05-02', 'Ali Shah'),
(9, 7, 9000, '2026-05-18', 'Ameer Shah'),
(10, 9, 15000, '2026-07-11', 'Ali Shah');


INSERT INTO "cash_sales" ("id", "customer_id", "product_id", "unit_id", "price", "datetime", "receiver", "status") VALUES
(1, 6, 5, NULL, 9000, '2026-02-14', 'Ali Shah', 'paid-off'),
(2, 6, 5, NULL, 9000, '2026-02-14', 'Ali Shah', 'paid-off'),
(3, 7, 3, 7, 92000, '2026-03-10', 'Ameer Shah', 'paid-off'),
(4, 8, 8, NULL, 54000, '2026-03-22', 'Ali Shah', 'paid-off'),
(5, 9, 10, NULL, 31000, '2026-04-09', 'Ameer Shah', 'paid-off'),
(6, 10, 4, 10, 46000, '2026-04-19', 'Ali Shah', 'paid-off'),
(7, 3, 9, NULL, 8500, '2026-05-04', 'Ameer Shah', 'returned'),
(8, 4, 6, NULL, 34000, '2026-05-29', 'Ali Shah', 'paid-off'),
(9, 5, 3, 8, 92000, '2026-06-15', 'Ameer Shah', 'paid-off'),
(10, 1, 1, 2, 160000, '2026-07-02', 'Ali Shah', 'paid-off');



-- How you calculate the balance dynamically without storing it:
SELECT 
    a.id AS account_id,
    a.price,
    COALESCE(SUM(t.amount), 0) AS total_paid,
    (a.price - COALESCE(SUM(t.amount), 0)) AS remaining_balance
FROM accounts a
LEFT JOIN installment_transactions t ON a.id = t.account_id
WHERE a.id = ?;