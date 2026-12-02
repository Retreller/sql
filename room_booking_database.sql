CREATE TABLE members (
    member_id NUMBER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    id_number VARCHAR(30) UNIQUE NOT NULL,
    phone VARCHAR(25)
);

CREATE TABLE buildings (
    building_id NUMBER PRIMARY KEY,
    city VARCHAR(80) NOT NULL,
    address VARCHAR(150) NOT NULL,
    phone VARCHAR(25)
);

CREATE TABLE rooms (
    room_id NUMBER PRIMARY KEY,
    building_id NUMBER NOT NULL,
    room_name VARCHAR(100) NOT NULL,
    room_code VARCHAR(20) UNIQUE NOT NULL,
    capacity NUMBER CHECK(capacity > 0),
    FOREIGN KEY (building_id) REFERENCES buildings(building_id)
);

CREATE TABLE bookings (
    booking_id NUMBER PRIMARY KEY,
    member_id NUMBER NOT NULL,
    room_id NUMBER NOT NULL,
    start_time TIMESTAMP NOT NULL,
    end_time TIMESTAMP NOT NULL,
    CHECK(end_time > start_time),
    FOREIGN KEY(member_id) REFERENCES members(member_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);


INSERT INTO members (member_id, first_name, last_name, email, id_number, phone)
VALUES (1, 'Narek', 'Avetisyan', 'narek.avetisyan@gmail.com', 'AM501234', '+37477111111');

INSERT INTO members (member_id, first_name, last_name, email, id_number, phone)
VALUES (2, 'Lilit', 'Margaryan', 'lilit.margaryan@gmail.com', 'AM605678', '+37455222222');


INSERT INTO buildings (building_id, city, address, phone)
VALUES (1, 'Yerevan', 'Tumanyan St 8', '+37410600001');

INSERT INTO buildings (building_id, city, address, phone)
VALUES (2, 'Vanadzor', 'Tigranyan St 21', '+37432250002');


INSERT INTO rooms (room_id, building_id, room_name, room_code, capacity)
VALUES (1, 1, 'Meeting Hall', 'YRV-01', 8);

INSERT INTO rooms (room_id, building_id, room_name, room_code, capacity)
VALUES (2, 2, 'Conference Room', 'VND-01', 5);


INSERT INTO bookings (booking_id, member_id, room_id, start_time, end_time)
VALUES (1, 1, 1, TIMESTAMP '2026-12-03 09:00:00', TIMESTAMP '2026-12-03 11:00:00');

INSERT INTO bookings (booking_id, member_id, room_id, start_time, end_time)
VALUES (2, 2, 2, TIMESTAMP '2026-12-04 14:00:00', TIMESTAMP '2026-12-04 15:30:00');
