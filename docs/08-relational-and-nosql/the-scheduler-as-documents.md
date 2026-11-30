# Scheduler as documents

## Goal
In docs/08-relational-and-nosql/shift-document.json, model one shift with its slots and bookings as a document. In your evidence file, list three queries from this course that become harder in a document store and one that becomes easier, explaining each with reference to joins, duplication, integrity or transactions. Then create volunteer_profiles with a jsonb column in sql/08-relational-and-nosql/profiles.sql, insert five profiles with varying shapes, and write one containment query with @> and one extraction query with ->>.

## Steps taken
1. Created a JSON document representing one shift, with its warehouse details, slots and bookings embedded within it
2. Compared four queries from the course to identify which would become harder or easier when using a document database, considering joins, duplication, integrity and transactions
3. Created the volunteer_profiles table in PostgreSQL with a JSONB column linked to the existing volunteers table
4. Inserted five volunteer profiles with different JSON structures, including varying languages, availability, skills and training information
5. Ran a containment query using @> to find Portuguese speakers and an extraction query using ->> to find volunteers available on Saturdays. Both queries returned the expected results

## Commands
\i sql/08-relational-and-nosql/profiles.sql


## Results
CREATE TABLE
INSERT 0 5
 volunteer_id |  languages
--------------+--------------
            1 | ["en", "pt"]
(1 row)

 volunteer_id
--------------
            1
            3
(2 rows)

## Observations
Three queries that become harder in nosql:

1. Finding available slots: In the relational database, joins and aggregation allowed available slots to be identified based on their booking counts and capacity. In a document database, bookings are embedded within slots, making it more difficult to filter and aggregate booking information across multiple shifts
2. Finding all bookings for a volunteer: In the relational database the bookings, slots and shifts tables could be joined to retrieve a volunteer's bookings. In the document model, bookings are nested inside slots and shifts, meaning multiple documents may need to be searched. Volunteer information may also need to be duplicated across bookings
3. Preventing overbooking: The relational database used transactions and SELECT..FOR UPDATE to lock a slot, check its capacity and safely insert a booking. In a document database, concurrent updates and capacity checks require careful handling to maintain booking integrity and prevent overbooking

One query that becomes easier in nosql:
4. Retrieving a complete shift rota: In the relational database, retrieving a shift with all its slots and bookings required multiple joins. In the document model, this information is embedded within one document, allowing the complete shift to be retrieved without joins