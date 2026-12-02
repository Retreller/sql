# Coworking Space Room Booking Database

Create a simple relational database for a coworking space company that rents meeting rooms to members. The goal is to practice creating tables, relationships, primary keys, foreign keys, basic constraints, and SQL queries.

## 1. Database Tables

* members
  * `member_id`
  * `first_name`
  * `last_name`
  * `email`
  * `id_number`
  * `phone`
* buildings
  * `building_id`
  * `city`
  * `address`
  * `phone`
* rooms
  * `room_id`
  * `building_id`
  * `room_name`
  * `room_code`
  * `capacity`
* bookings
  * `booking_id`
  * `member_id`
  * `room_id`
  * `start_time`
  * `end_time`

## 2. Relationships

* A building can have many rooms.
* Each room belongs to one building.
* A member can make many bookings.
* A room can be included in many bookings.
* Each booking belongs to one member.
* Each booking is for one room.
* The relationships between tables are implemented using foreign keys.

## 3. Constraints

* Every table has a `PRIMARY KEY`.
* Member `email` is `UNIQUE` and `NOT NULL`.
* Member `id_number` is `UNIQUE` and `NOT NULL`.
* Room `room_code` is `UNIQUE` and `NOT NULL`.
* `room_name`, `city`, `address`, `first_name`, and `last_name` are `NOT NULL`.
* Room `capacity` must be greater than 0 (`CHECK`).
* Booking `end_time` must be greater than `start_time`.
* All foreign keys reference the appropriate tables.

## 4. Sample Data

* 2 members
* 2 buildings
* 2 rooms
* 2 bookings

## 5. SQL Queries

* Display all members.
* Display all rooms with their buildings.
* Display all bookings with member names, room names, and booking times.
* Display all bookings for a selected member.
* Display all bookings for a selected room.
* Count how many bookings each member has.
* Display rooms located in a specific city.
* Display bookings ordered by start time.
