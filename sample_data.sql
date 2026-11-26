-- people table data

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

-- -- products table data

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


-- -- sample data for unit table

INSERT INTO "unit" ("id", "product_id", "engine_number", "chassis_number", "imei_1", "imei_2") VALUES
(1, 1, 'ENG-CD70-9001', 'CHS-CD70-9001', NULL, NULL),
(4, 2, 'ENG-CG125-4001', 'CHS-CG125-4001', NULL, NULL),
(6, 3, NULL, NULL, '351111001111001', '351111001111002'),
(9, 4, NULL, NULL, '862222002222001', '862222002222002');