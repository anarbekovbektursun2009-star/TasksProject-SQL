CREATE TABLE hospitals(
                          id     SERIAL PRIMARY KEY ,
                          hospital_name   VARCHAR,
                          address VARCHAR
);

CREATE TABLE departments (
                             id     SERIAL PRIMARY KEY,
                             department_name VARCHAR,
                             hospital_id INT REFERENCES hospitals(id)
);

CREATE TYPE gender as enum ('Male','Female');
CREATE TYPE specialization AS ENUM ('DERMOTOLOGIST','CARDIOLOGIST','ALLERGIST','ORTOPEDIST','PSYCHIATRIST');

CREATE TABLE doctors(
                        id SERIAL PRIMARY KEY,
                        first_name  VARCHAR,
                        last_name   VARCHAR,
                        experience  INT,
                        email  VARCHAR,
                        gender gender,
                        specialization  specialization,
                        department_id INT REFERENCES departments(id)
);

CREATE TABLE patients (
                          id SERIAL PRIMARY KEY,
                          first_name VARCHAR,
                          last_name   VARCHAR,
                          phone_number VARCHAR,
                          email  VARCHAR,
                          gender gender,
                          hospital_id INT REFERENCES hospitals(id),
                          doctor_id INT REFERENCES departments(id),
                          age INT
);

insert into hospitals (id, hospital_name, address)
values (1, 'Red Centre', '10548 Reindahl Circle');
insert into departments (id, department_name, hospital_id)
values (1, 'Neurology', 1);
insert into departments (id, department_name, hospital_id)
values (2, 'Oncology', 1);
insert into departments (id, department_name, hospital_id)
values (3, 'Cardiology', 1);
insert into departments (id, department_name, hospital_id)
values (4, 'Emergency Health', 1);
insert into departments (id, department_name, hospital_id)
values (5, 'Anesthesiology', 1);
insert into departments (id, department_name, hospital_id)
values (6, 'Surgical', 1);
insert into departments (id, department_name, hospital_id)
values (7, 'Pediatric', 1);
insert into departments (id, department_name, hospital_id)
values (8, 'Psychical', 1);
insert into departments (id, department_name, hospital_id)
values (9, 'Intensive', 1);
insert into departments (id, department_name, hospital_id)
values (10, 'Nursery', 1);

insert into doctors (id, first_name, last_name, email, experience, gender, specialization, department_id)
values (1, 'Dulcy', 'Jerson', 'djerson0@amazon.com', 1, 'Female', 'DERMOTOLOGIST', 1);
insert into doctors (id, first_name, last_name, email, experience, gender, specialization, department_id)
values (2, 'Conrado', 'Placide', 'cplacide1@friendfeed.com', 2, 'Male', 'ALLERGIST', 2);
insert into doctors (id, first_name, last_name, email, experience, gender, specialization, department_id)
values (3, 'Durand', 'Dreghorn', 'ddreghorn2@utexas.edu', 3, 'Male', 'CARDIOLOGIST', 6);
insert into doctors (id, first_name, last_name, email, experience, gender, specialization, department_id)
values (4, 'Miller', 'Caddies', 'mcaddies3@barnesandnoble.com', 4, 'Male', 'DERMOTOLOGIST', 4);
insert into doctors (id, first_name, last_name, email, experience, gender, specialization, department_id)
values (5, 'Trevor', 'Avon', 'tavon4@arizona.edu', 5, 'Male', 'ORTOPEDIST', 4);
insert into doctors (id, first_name, last_name, email, experience, gender, specialization, department_id)
values (6, 'Marvin', 'Crix', 'mcrix5@bloomberg.com', 6, 'Male', 'CARDIOLOGIST', 5);
insert into doctors (id, first_name, last_name, email, experience, gender, specialization, department_id)
values (7, 'Vail', 'Baily', 'vbaily6@symantec.com', 7, 'Male', 'ALLERGIST', 4);
insert into doctors (id, first_name, last_name, email, experience, gender, specialization, department_id)
values (8, 'Yvette', 'Van Der Weedenburg', 'yvanderweedenburg7@ucsd.edu', 8, 'Female', 'PSYCHIATRIST', 5);
insert into doctors (id, first_name, last_name, email, experience, gender, specialization, department_id)
values (9, 'Mil', 'Gwillim', 'mgwillim8@nba.com', 4, 'Female', 'ORTOPEDIST', 2);
insert into doctors (id, first_name, last_name, email, experience, gender, specialization, department_id)
values (10, 'Angy', 'Minor', 'aminor9@auda.org.au', 10, 'Female', 'DERMOTOLOGIST', 5);
insert into doctors (id, first_name, last_name, email, experience, gender, specialization, department_id)
values (11, 'Cassey', 'De la Barre', 'cdelabarrea@biblegateway.com', 5, 'Female', 'ALLERGIST', 7);
insert into doctors (id, first_name, last_name, email, experience, gender, specialization, department_id)
values (12, 'Gaultiero', 'Goldie', 'ggoldieb@howstuffworks.com', 12, 'Male', 'CARDIOLOGIST', 6);
insert into doctors (id, first_name, last_name, email, experience, gender, specialization, department_id)
values (13, 'Susannah', 'Ryce', 'srycec@foxnews.com', 15, 'Female', 'PSYCHIATRIST', 8);
insert into doctors (id, first_name, last_name, email, experience, gender, specialization, department_id)
values (14, 'Eustacia', 'Caghy', 'ecaghyd@liveinternet.ru', 10, 'Female', 'DERMOTOLOGIST', 9);
insert into doctors (id, first_name, last_name, email, experience, gender, specialization, department_id)
values (15, 'Kariotta', 'Ferrettini', 'kferrettinie@phoca.cz', 15, 'Female', 'PSYCHIATRIST', 8);

insert into patients (id, first_name, last_name, email, phone_number, gender, hospital_id, doctor_id, age)
values (1, 'Lea', 'Witch', 'lwitch0@printfriendly.com', 7034943573, 'Female', 1, 3,73);
insert into patients (id, first_name, last_name, email, phone_number, gender, hospital_id, doctor_id, age)
values (2, 'Saraann', 'Seleway', 'sseleway1@discuz.net', 7042731563, 'Female', 1, 2,7);
insert into patients (id, first_name, last_name, email, phone_number, gender, hospital_id, doctor_id, age)
values (3, 'Thaxter', 'Bartley', 'tbartley2@reference.com', 5029541489, 'Male', 1, 3,56);
insert into patients (id, first_name, last_name, email, phone_number, gender, hospital_id, doctor_id, age)
values (4, 'Evvy', 'Mintoff', 'emintoff3@house.gov', 5047624512, 'Female', 1, 4,25);
insert into patients (id, first_name, last_name, email, phone_number, gender, hospital_id, doctor_id, age)
values (5, 'Fonsie', 'Fairholm', 'ffairholm4@dedecms.com', 5038828192, 'Male', 1, 5,43);
insert into patients (id, first_name, last_name, email, phone_number, gender, hospital_id, doctor_id, age)
values (6, 'Arda', 'Canadine', 'acanadine5@howstuffworks.com', 7069307149, 'Female', 1, 5,66);
insert into patients (id, first_name, last_name, email, phone_number, gender, hospital_id, doctor_id, age)
values (7, 'Elvira', 'Churchlow', 'echurchlow6@weebly.com', 7054337678, 'Female', 1, 3,32);
insert into patients (id, first_name, last_name, email, phone_number, gender, hospital_id, doctor_id, age)
values (8, 'Marty', 'Targetter', 'mtargetter7@vinaora.com', 5042600657, 'Male', 1, 2,12);
insert into patients (id, first_name, last_name, email, phone_number, gender, hospital_id, doctor_id, age)
values (9, 'Thaddeus', 'Scotts', 'tscotts8@chronoengine.com', 7054131954, 'Male', 1, 7,41);
insert into patients (id, first_name, last_name, email, phone_number, gender, hospital_id, doctor_id, age)
values (10, 'Freddy', 'Skilbeck', 'fskilbeck9@archive.org', 5057985117, 'Male', 1, 5,55);
insert into patients (id, first_name, last_name, email, phone_number, gender, hospital_id, doctor_id, age)
values (11, 'Kenn', 'Leif', 'kleifa@bloglovin.com', 7094159807, 'Male', 1, 6,19);
insert into patients (id, first_name, last_name, email, phone_number, gender, hospital_id, doctor_id, age)
values (12, 'Abdel', 'Lethebridge', 'alethebridgeb@wired.com', 7095010261, 'Male', 1, 8,38);
insert into patients (id, first_name, last_name, email, phone_number, gender, hospital_id, doctor_id, age)
values (13, 'Brandon', 'Jeaycock', 'bjeaycockc@booking.com', 5055207270, 'Male', 1, 4,54);
insert into patients (id, first_name, last_name, email, phone_number, gender, hospital_id, doctor_id, age)
values (14, 'Brew', 'Wloch', 'bwlochd@delicious.com', 7094319667, 'Male', 1, 2,17);
insert into patients (id, first_name, last_name, email, phone_number, gender, hospital_id, doctor_id, age)
values (15, 'Sonny', 'Labusch', 'slabusche@flickr.com', 5009884214, 'Female', 1, 8,88);



SELECT * FROM patients
WHERE doctor_id IN (
    SELECT id FROM doctors
    WHERE department_id IN (
        SELECT id FROM departments
        WHERE department_name = 'Surgical'
    )
);

SELECT * FROM departments
WHERE id IN (
    SELECT department_id FROM doctors
    WHERE first_name = 'John'
);

SELECT * FROM patients p
         WHERE p.doctor_id IN
            (SELECT id FROM doctors WHERE experience>=10);


SELECT *, (
    SELECT COUNT(*) FROM patients
    WHERE doctor_id = doctors.id
) AS patient_count
FROM doctors;

SELECT * FROM patients
WHERE doctor_id NOT IN (
    SELECT id FROM doctors
);

SELECT * FROM doctors
WHERE id NOT IN (
    SELECT DISTINCT doctor_id FROM patients
    WHERE doctor_id IS NOT NULL
);

SELECT * FROM doctors
WHERE id IN (
    SELECT doctor_id FROM patients
    WHERE age > 60
);

SELECT * FROM patients
WHERE doctor_id IN (
    SELECT id FROM doctors
    WHERE first_name = 'Conrado' AND last_name = 'Placide'
);

SELECT * FROM doctors
WHERE department_id IN (
    SELECT id FROM departments
    WHERE department_name = 'Intensive'
) AND id IN (
    SELECT doctor_id FROM patients
    GROUP BY doctor_id
    HAVING COUNT(*) > 3
);

SELECT * FROM departments
WHERE id IN (
    SELECT DISTINCT department_id FROM doctors
    WHERE id IN (
        SELECT doctor_id FROM patients
    ) AND experience < 5
);

SELECT * FROM patients
WHERE doctor_id IN (
    SELECT id FROM doctors
    WHERE specialization = 'DERMOTOLOGIST'
);

SELECT specialization, (
    SELECT COUNT(*) FROM doctors d2
    WHERE d2.specialization = d1.specialization
) AS doctor_count
FROM doctors d1
GROUP BY specialization;

SELECT * FROM patients
WHERE doctor_id IN (
    SELECT id FROM doctors
    WHERE specialization = (
        SELECT specialization FROM doctors
        GROUP BY specialization
        ORDER BY COUNT(*) ASC
        LIMIT 1
    )
);

SELECT * FROM patients
WHERE doctor_id IN (
    SELECT id FROM doctors
    WHERE specialization = 'CARDIOLOGIST'
);

SELECT * FROM doctors
WHERE department_id IN (
    SELECT id FROM departments
    WHERE department_name = 'Neurology'
) AND id IN (
    SELECT doctor_id FROM patients
    GROUP BY doctor_id
    HAVING COUNT(*) > 3
);