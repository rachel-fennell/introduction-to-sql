select id, slot_id, volunteer_id, status from bookings limit 5;

begin;

savepoint test_not_null;

insert into bookings (slot_id, volunteer_id, status, booked_at)
values (120, 9, null, now());

rollback to savepoint test_not_null;


savepoint test_check;

insert into bookings (slot_id, volunteer_id, status, booked_at)
values (120, 9, 'pending', now());

rollback to savepoint test_check;


savepoint test_unique;

insert into bookings (slot_id, volunteer_id, status, booked_at)
values (1, 2, 'booked', now());

rollback to savepoint test_unique;


savepoint test_foreign_key;

insert into bookings (slot_id, volunteer_id, status, booked_at)
values (-1, 1, 'booked', now());

rollback to savepoint test_foreign_key;


rollback;






