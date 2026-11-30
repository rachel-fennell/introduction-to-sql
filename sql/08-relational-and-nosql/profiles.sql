create table volunteer_profiles (
    volunteer_id bigint primary key references volunteers (id),
    profile      jsonb  not null
);

insert into volunteer_profiles values
    (1, '{"languages": ["en", "pt"], "availability": {"saturday": true}}'),
    (2, '{"languages": ["en"], "availability": {"saturday": false, "weekday_evenings": true}}'),
    (3, '{"languages": ["en", "es"], "availability": {"saturday": true}, "skills": ["sorting"]}'),
    (4, '{"languages": ["fr"], "availability": {"weekday_evenings": true}, "training": "First aid"}'),
    (5, '{"languages": ["en", "de"], "availability": {"saturday": false}, "skills": ["driving", "packing"], "experience": 3}');


-- Who speaks Portuguese?  @> means "contains"
select volunteer_id, profile -> 'languages' as languages
from volunteer_profiles
where profile @> '{"languages": ["pt"]}';

-- Who is available on Saturdays?  ->> extracts a value as text
select volunteer_id
from volunteer_profiles
where (profile -> 'availability' ->> 'saturday')::boolean;