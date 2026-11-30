# Changing bookings safely

## Goal
In sql/07-changing-data-transactions-and-constraints/safe-changes.sql, inside one transaction that ends with rollback: insert a booking with returning, cancel it with returning old.status and new.status, upsert the same booking with on conflict and show it updates, and delete it. Before each update or delete, run the matching select and compare its row count with the count psql reports. Then trigger one not-null, check, unique and foreign key violation and record each error and constraint name. 

## Steps taken
1. Created a SQL script named safe-changes.sql to practise inserting, updating, upserting and deleting booking records within a transaction using BEGIN and ROLLBACK
2. Tested the four database constraints (`NOT NULL`, `CHECK`, `UNIQUE` and `FOREIGN KEY`) by attempting to insert invalid data. Used SAVEPOINT to recover from each error, recording the error messages and constraint names returned by PostgreSQL

## Commands
scheduler=# \i /sql/07-changing-data-transactions-and-constraints/safe-changes.sql
scheduler=# \i /sql/07-changing-data-transactions-and-constraints/constraint-checks.sql

## Results

BEGIN
 id  | slot_id | volunteer_id | status
-----+---------+--------------+--------
 175 |     120 |            9 | booked
(1 row)

INSERT 0 1
 id  | status
-----+--------
 175 | booked
(1 row)

  was   |    now    | id  | slot_id | volunteer_id
--------+-----------+-----+---------+--------------
 booked | cancelled | 175 |     120 |            9
(1 row)

UPDATE 1
 id  |  status
-----+-----------
 175 | cancelled
(1 row)

 id | status
----+--------
(0 rows)

 id  | slot_id | volunteer_id | status
-----+---------+--------------+--------
 176 |     120 |            1 | booked
(1 row)

INSERT 0 1
 id  | status
-----+--------
 176 | booked
(1 row)

  was   |    now    | id  | slot_id | volunteer_id
--------+-----------+-----+---------+--------------
 booked | cancelled | 176 |     120 |            1
(1 row)

INSERT 0 1
 id  |  status
-----+-----------
 176 | cancelled
(1 row)

 id  |  status
-----+-----------
 176 | cancelled
(1 row)

DELETE 1
 id | status
----+--------
(0 rows)

ROLLBACK


psql:/sql/07-changing-data-transactions-and-constraints/constraint-checks.sql:8: ERROR:  null value in column "status" of relation "bookings" violates not-null constraint
DETAIL:  Failing row contains (178, 120, 9, null, 2026-11-30 16:44:15.577651+00).
ROLLBACK
SAVEPOINT
psql:/sql/07-changing-data-transactions-and-constraints/constraint-checks.sql:16: ERROR:  new row for relation "bookings" violates check constraint "bookings_status_check"
DETAIL:  Failing row contains (179, 120, 9, pending, 2026-11-30 16:44:15.577651+00).
ROLLBACK
SAVEPOINT
psql:/sql/07-changing-data-transactions-and-constraints/constraint-checks.sql:24: ERROR:  duplicate key value violates unique constraint "bookings_slot_id_volunteer_id_key"
DETAIL:  Key (slot_id, volunteer_id)=(1, 2) already exists.
ROLLBACK
SAVEPOINT
psql:/sql/07-changing-data-transactions-and-constraints/constraint-checks.sql:32: ERROR:  insert or update on table "bookings" violates foreign key constraint "bookings_slot_id_fkey"
DETAIL:  Key (slot_id)=(-1) is not present in table "slots".
ROLLBACK

## Observations
