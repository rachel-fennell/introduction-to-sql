begin;

insert into bookings (slot_id, volunteer_id, status, booked_at)
values (120, 9, 'booked', now())
returning id, slot_id, volunteer_id, status;

select id, status from bookings where slot_id = 120 and volunteer_id = 9 and status = 'booked';

update bookings
set status = 'cancelled'
where slot_id = 120 and volunteer_id = 9 and status = 'booked'
returning old.status as was, new.status as now,id, slot_id, volunteer_id;

select id, status from bookings where slot_id = 120 and volunteer_id = 9;
select id, status from bookings where slot_id = 120 and volunteer_id = 1;


insert into bookings (slot_id, volunteer_id, status, booked_at)
values (120, 1, 'booked', now())
on conflict (slot_id, volunteer_id)
do update set status = excluded.status
returning id, slot_id, volunteer_id, status;

select id, status from bookings where slot_id = 120 and volunteer_id = 1;

insert into bookings (slot_id, volunteer_id, status, booked_at)
values (120, 1, 'cancelled', now())
on conflict (slot_id, volunteer_id)
do update set status = excluded.status
returning old.status as was, new.status as now,id, slot_id, volunteer_id;

select id, status from bookings where slot_id = 120 and volunteer_id = 1;

select id, status from bookings where slot_id = 120 and volunteer_id = 1;

delete from bookings
where slot_id = 120 and volunteer_id = 1;

select id, status from bookings where slot_id = 120 and volunteer_id = 1;

rollback;

