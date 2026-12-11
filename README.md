# Installment & Cash Retail Database

A normalized SQLite database built for a local electronics and motorcycle shop in Pakistan to replace manual paper registers with structured credit, payment, and inventory tracking.

Developed as the final project for Harvard's CS50 SQL.

## Overview

Running a local installment business involves managing credit contracts, guarantors, monthly payment histories, and high-value items like motorcycles and smartphones alongside everyday cash sales. Paper ledgers make it easy to lose track of remaining balances or serial numbers when an item is repossessed and resold.

This database solves those operational problems using relational tables, database triggers, and indexes:

* **Unified People Records:** Customers, guarantors, and cash buyers live in a single `people` table without duplicating profiles or hardcoding fixed roles.
* **Serialized & Non-Serialized Inventory:** Separates generic product models (`products`) from physical serialized units (`unit`) so engine numbers, chassis numbers, and IMEIs are tracked for motorcycles and phones without cluttering standard appliances like fans or coolers.
* **Repossession & Resale Lifecycle:** Keeps physical unit details independent of individual sales, allowing a repossessed motorcycle or phone to be resold to a new customer while preserving the previous customer's contract history.
* **Dynamic Balances:** Avoids storing static remaining balances on accounts or transactions, calculating owed amounts dynamically from sales and payment records to prevent math discrepancies.
* **Itemized Cash Sales:** Logs one-time cash purchases per item (`cash_sales`) without requiring a credit account, keeping individual prices clear for returns or exchanges.
* **Rule Enforcement via Triggers:** Uses SQLite triggers to block customers from guaranteeing their own accounts, prevent active serialized units from being assigned to two installment contracts at once, and automatically log advance payments into the transaction ledger.

## Project Structure

* `schema.sql`: Complete SQLite database schema, including tables, constraints, triggers, and indexes.
* `queries.sql`: Sample data insertion queries, account balance calculations, and reporting queries.
* `DESIGN.md`: Detailed breakdown of the database scope, functional requirements, entities, relationships, optimizations, and limitations.

## Architecture & Design Details

For a complete explanation of every table, column, relationship, index, and design tradeoff, see [DESIGN.md](DESIGN.md).

## Getting Started

To create and test the database locally using SQLite:

```bash
sqlite3 shop.db