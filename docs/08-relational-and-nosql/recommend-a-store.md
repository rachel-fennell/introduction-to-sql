# Recommending a store

## Goal
For each scenario, recommend a database family and whether it replaces or complements PostgreSQL: user session cache looked up by session id; volunteer scheduling with capacity rules; delivery routes where each stop depends on others; warehouse freezer temperature readings every second from 40 sensors. Justify each recommendation against at least two checklist items from this module.

## Steps taken
1. Identified the dominant reads, writes and rules for each scenario
2. Chose a family and state whether it complements or replaces PostgreSQL
3. Referenced at least two checklist items per scenario

## Commands


## Results
1. User session cache – Key-value 
- Strength: Very fast and simple lookups using a key, making it suitable for retrieving sessions by session ID.
- Weakness: Queries are limited to key-based lookups or secondary indexes.

PostgreSQL relationship: Complements PostgreSQL by handling session lookups separately.

2. Volunteer scheduling – Relational 
- Strength: Relational databases are suitable for structured data with relationships between volunteers, shifts, slots and bookings.
- Requirement: Capacity rules require reliable relationships and data integrity.

PostgreSQL relationship: Retains PostgreSQL as the primary database for managing volunteer scheduling.

3. Delivery routes – Graph 
- Strength: Graph databases are designed for traversing deep relationships and dependency chains.
- Weakness: Less suited to bulk aggregation and reporting.

PostgreSQL relationship: Complements PostgreSQL by handling the relationships and dependencies between delivery stops.

4. Freezer temperature readings – Wide-column 
- Strength: Designed for massive write throughput across data centres, making it suitable for large volumes of sensor readings.
- Weakness: Queries must be designed around partition keys in advance.

PostgreSQL relationship: Complements PostgreSQL by handling the high-volume readings separately.

## Observations
