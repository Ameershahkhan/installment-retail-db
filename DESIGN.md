# Design Document

By Ameer Shah Khan

## Scope

This database is designed for a local electronics and motorcycle retail shop in Pakistan that sells items both on monthly installments and through direct cash purchases. 

In an installment business, keeping track of customer balances, guarantors, and high-value serialized items (such as motorcycles and mobile phones) on paper registers leads to calculation mistakes and lost records. This database replaces manual registers with a structured SQLite system.

### Included in Scope
* Storing information for customers and guarantors without duplicating records when one person plays both roles.
* Managing installment contracts, monthly payment logs, and advance payments.
* Separating serialized products (motorcycles, smartphones) from non-serialized products (fans, coolers, washing machines).
* Tracking physical units by engine number, chassis number, and IMEI across repossessions and resales.
* Recording itemized one-time cash sales.

### Out of Scope
* Wholesale supplier purchasing and warehouse stock counts before items are sold.
* Employee payroll, shop utility expenses, and tax filing.
* Automated SMS payment reminders.

---

## Functional Requirements

Users of this database (the shop owner and staff) will be able to:

* Register new people and link them as customers on installment accounts, guarantors on other people's accounts, or cash buyers.
* Prevent a customer from being assigned as the guarantor for their own account.
* Record installment sales with multiple items and calculate remaining balances dynamically without storing static totals.
* Track specific physical units when a motorcycle or phone is repossessed and later resold to a new customer, while blocking an active unit from being sold to two customers at once.
* Log monthly installment payments and view active account balances.
* Record itemized cash sales so individual product prices remain clear if a customer returns one item from a multi-item purchase.

---

## Representation

### Entities

The database consists of the following eight tables:

#### `people`
Stores every individual who interacts with the shop, whether as a customer, a guarantor, or both.
* `id`: Integer primary key uniquely identifying each person.
* `first_name`: Text, required.
* `last_name`: Text, required.
* `address`: Text, required, used for local verification and recovery visits.
* `cnic`: Text, optional national identity number for contract verification.
* `phone_number`: Text, required primary contact number.
* `phone_number_2`: Text, optional secondary contact number.

#### `accounts`
Represents an installment credit agreement opened by a customer. Total contract value is not stored here because it is calculated dynamically from the items attached to the account.
* `id`: Integer primary key uniquely identifying each installment account.
* `customer_id`: Integer foreign key referencing `people(id)`.
* `datetime`: Text date when the account was opened, defaulting to `CURRENT_DATE`.
* `installment_date`: Text date indicating the monthly due date for installments.
* `advance_payment`: Integer representing the initial down payment, constrained to `>= 0`.
* `monthly_installment`: Integer representing the agreed monthly payment amount, constrained to `>= 0`.

#### `guarantees`
Junction table linking guarantors to specific installment accounts.
* `guarantor_id`: Integer foreign key referencing `people(id)`.
* `account_id`: Integer foreign key referencing `accounts(id)`.
* Composite primary key on `(guarantor_id, account_id)` so the same person cannot guarantee the same account twice.

#### `products`
Generic catalog of product models sold in the shop.
* `id`: Integer primary key uniquely identifying each product model.
* `title`: Text, required name of the product.
* `description`: Text, optional details about the product.
* `brand`: Text, required manufacturer or brand name.
* `model_number`: Text, required model identifier.

#### `unit`
Stores unique serial identifiers for physical items that require individual tracking, such as motorcycles and mobile phones. Keeping this separate from sales allows a repossessed unit to be resold later without violating unique constraints or deleting past customer history.
* `id`: Integer primary key uniquely identifying each physical unit.
* `product_id`: Integer foreign key referencing `products(id)`.
* `engine_number`: Text, unique engine serial number for motorcycles (nullable for phones).
* `chassis_number`: Text, unique frame serial number for motorcycles (nullable for phones).
* `imei_1`: Text, unique primary IMEI for mobile phones (nullable for motorcycles).
* `imei_2`: Text, unique secondary IMEI for mobile phones (nullable for motorcycles).

#### `installment_sales`
Links installment accounts to the specific products and physical units purchased. Using a surrogate primary key (`id`) allows an account to buy multiple units of the same product model.
* `id`: Integer primary key uniquely identifying each line item sold on installment.
* `account_id`: Integer foreign key referencing `accounts(id)`.
* `product_id`: Integer foreign key referencing `products(id)`.
* `unit_id`: Integer foreign key referencing `unit(id)`, left `NULL` for non-serialized appliances like fans or coolers.
* `price`: Integer sale price of that specific item, constrained to `> 0`.
* `status`: Text state of the item, restricted to `'on-installment'`, `'paid-off'`, `'repossessed'`, or `'returned'`.

#### `installment_transactions`
Ledger of every payment received toward an installment account (including initial advance payments logged via trigger). Remaining balances are calculated dynamically from sales minus payments rather than stored statically.
* `id`: Integer primary key uniquely identifying each payment entry.
* `account_id`: Integer foreign key referencing `accounts(id)`.
* `amount`: Integer amount received, constrained to `> 0`.
* `datetime`: Text date of the payment, defaulting to `CURRENT_DATE`.
* `receiver`: Text name of the shop representative who collected the cash.

#### `cash_sales`
Records one-time cash purchases where no credit account or guarantor is needed. Each item is logged as its own row so returns and price disputes are easy to verify.
* `id`: Integer primary key uniquely identifying each cash sale item.
* `customer_id`: Integer foreign key referencing `people(id)`.
* `product_id`: Integer foreign key referencing `products(id)`.
* `unit_id`: Integer foreign key referencing `unit(id)`, left `NULL` for non-serialized items.
* `price`: Integer price paid for that item, constrained to `> 0`.
* `datetime`: Text date of the cash sale, defaulting to `CURRENT_DATE`.
* `receiver`: Text name of the shop representative who received the cash.
* `status`: Text state of the cash item, restricted to `'paid-off'` or `'returned'`.

### Relationships

The below entity relationship diagram describes the relationships among the entities in the database.

![ER Diagram](diagram.png)

* **People to Accounts (One-to-Many):** One person can open multiple installment accounts over time, while each account belongs to one customer.
* **People to Accounts via Guarantees (Many-to-Many):** An installment account can have multiple guarantors, and one person can act as a guarantor for multiple accounts.
* **Products to Units (One-to-Many):** One generic product model (such as a 70cc motorcycle) corresponds to many individual physical units with unique chassis and engine numbers.
* **Accounts to Installment Sales (One-to-Many):** One installment account can include several purchased items, each tracked as a separate row.
* **Units to Installment Sales (One-to-Many over time):** A single physical unit can appear in multiple installment sales across its lifetime if it is repossessed and resold, though database triggers prevent it from being `'on-installment'` in two places at the same time.
* **Accounts to Installment Transactions (One-to-Many):** One account receives many installment payments over the life of the contract.
* **People and Products to Cash Sales (One-to-Many):** Customers and products connect directly through `cash_sales` without creating an installment account.

---

## Optimizations

### Indexes
Indexes were added on columns frequently used in daily lookups, customer searches, and table joins:
* `search_people_by_first_name` and `search_people_by_last_name` on `people` to quickly find customers and guarantors by name.
* `search_account_by_customer_id` on `accounts` to pull all contracts belonging to a customer.
* `search_guarantee_by_account_id` on `guarantees` to look up guarantors for a specific account (since `guarantor_id` is already covered first by the composite primary key).
* `search_product_by_title` on `products` and `search_unit_by_product_id` on `unit` for catalog and serial lookups.
* `search_transactions_by_datetime` and `search_transactions_by_account_id` on `installment_transactions` for daily cash logs and account balance calculations.
* `search_cash_sales_by_customer_id` on `cash_sales` and `search_installment_sales_by_account_id` on `installment_sales` to speed up customer purchase history queries.

### Triggers
Database triggers enforce business rules automatically at write time:
* `verify_guarantee`: Fires before inserting into `guarantees` and aborts the operation if `guarantor_id` matches the `customer_id` on that account.
* `verify_product_sale` and `verify_product_sales_when_updated`: Fire before inserting or updating rows in `installment_sales` to block assigning a `unit_id` as `'on-installment'` if that physical unit already has an active `'on-installment'` record.
* Advance payment logging trigger: Automatically records non-zero `advance_payment` values from `accounts` into `installment_transactions` so all money received lives in one ledger.

---

## Limitations

* **No pre-sale inventory tracking:** Units are only entered into the `unit` table when they are sold, so the database does not track unsold stock sitting in the shop.
* **Account-level payments:** Payments in `installment_transactions` are tied to an `account_id` rather than an individual item in `installment_sales`. If a customer buys two items on one account and one item is later repossessed, manual adjustment is needed to separate past payments between the two items.
* **Single-step cash payments:** `cash_sales` assumes full payment at the time of purchase and does not support partial cash deposits paid across multiple days.