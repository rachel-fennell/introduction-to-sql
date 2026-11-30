# Introduction to SQL

This repository contains my work for the Introduction to SQL course. It covers relational database concepts, PostgreSQL, SQL queries, data manipulation, transactions, constraints and relational versus NoSQL database design.

The project uses a volunteer scheduling database to practise querying and managing relational data, with additional exercises exploring document-based data modelling.

## Prerequisites
Before running the project, ensure you have installed:

- Docker Desktop
- Git
- PostgreSQL client tools

## Getting Started

### 1. Clone the repository
git clone https://github.com/rachel-fennell/introduction-to-sql.git
cd introduction-to-sql

### 2. Start the PostgreSQL database
docker compose up -d --wait

### 3. Load the seed data
docker compose exec db psql -U scheduler -d scheduler -v ON_ERROR_STOP=1 -f /sql/seed.sql

### 4. Open the scheduler
docker compose exec db psql -U scheduler -d scheduler

### 5. Run the SQL exercises
SQL exercises are organised into folders by module. Run the SQL files in numerical module order:

\i /sql/<module-name>/<file>.sql

Replace the paths with the SQL exercise you want to run

## Module Evidence Index
Each module contains documentation describing the exercises completed, the commands used and the results observed.

## Module Evidence Index

## Module Evidence Index
- Module 01 – Relational Basics and PostgreSQL: docs/01-relational-basics-and-postgresql/ | Tag: module-01
- Module 02 – Selecting and Filtering: docs/02-selecting-and-filtering/ | Tag: module-02
- Module 03 – Aggregation and Grouping: docs/03-aggregation-and-grouping/ | Tag: module-03
- Module 04 – Joins: docs/04-joins/ | Tag: module-04
- Module 05 – Subqueries and CTEs: docs/05-subqueries-and-ctes/ | Tag: module-05
- Module 06 – Window Functions: docs/06-window-functions/ | Tag: module-06
- Module 07 – Changing Data, Transactions and Constraints: docs/07-changing-data-transactions-and-constraints/ | Tag: module-07
- Module 08 – Relational and NoSQL: docs/08-relational-and-nosql/ | Tag: module-08

## Technologies Used
- PostgreSQL 18
- SQL
- Docker and Docker Compose
- Git and GitHub
- JSON and JSONB

