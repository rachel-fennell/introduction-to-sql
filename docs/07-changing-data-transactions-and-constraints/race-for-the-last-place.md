# Race for the last place

## Goal
Find a slot with exactly one place left. Open two terminals with docker compose exec db psql -U scheduler -d scheduler. In both, run begin and select ... for update on that slot; note which session waits. In the first, count bookings, insert a booking and commit; then watch the second continue and count again. Repeat without for update and show that both sessions can book, creating an overbooking. Clean up with rollback or by reseeding. 

## Steps taken
1. Queried the slots and bookings tables to identify a slot with exactly one remaining place. Slot ID 272 was selected
2. Opened two PostgreSQL terminal sessions and started transactions in both, using SELECT ... FOR UPDATE to lock slot 272. Session 2 waited while Session 1 inserted a booking and committed, after which Session 2 continued and observed the updated booking count
3. Reset the slot and repeated the process without using FOR UPDATE, allowing both sessions to initially read a booking count of 0. Different volunteers were then inserted in each session and both transactions were committed, demonstrating how the slot could become overbooked
4. Deleted the test bookings created during the demonstrations and verified that slot 272 had returned to its original booking count of 0


## Commands
BEGIN;

SELECT COUNT(*)
FROM bookings
WHERE slot_id = 272;

INSERT INTO bookings (slot_id, volunteer_id, status, booked_at)
VALUES (272, 1, 'booked', NOW())
RETURNING *;
COMMIT;

INSERT INTO bookings (slot_id, volunteer_id, status, booked_at)
VALUES (272, 2, 'booked', NOW())
RETURNING *;
COMMIT;

SELECT
    s.id,
    s.capacity,
    COUNT(b.id) AS booked,
    s.capacity - COUNT(b.id) AS remaining
FROM slots s
LEFT JOIN bookings b ON b.slot_id = s.id
WHERE s.id = 272
GROUP BY s.id, s.capacity;

## Results
 id | slot_id | volunteer_id | status | booked_at
----+---------+--------------+--------+-----------
(0 rows)

 count
-------
     0
(1 row)

 id  | slot_id | volunteer_id | status |           booked_at
-----+---------+--------------+--------+-------------------------------
 187 |     272 |            1 | booked | 2026-11-30 11:03:11.364054+00
(1 row)

ERROR:  duplicate key value violates unique constraint "bookings_slot_id_volunteer_id_key"
DETAIL:  Key (slot_id, volunteer_id)=(272, 1) already exists.

 id  | slot_id | volunteer_id | status |           booked_at
-----+---------+--------------+--------+-------------------------------
 188 |     272 |            2 | booked | 2026-11-30 11:03:15.843215+00
(1 row)

 id  | capacity | booked | remaining
-----+----------+--------+-----------
 272 |        1 |      2 |        -1
(1 row)


## Observations
