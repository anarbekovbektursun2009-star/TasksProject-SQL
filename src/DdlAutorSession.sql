CREATE TABLE Author (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  date_of_birth DATE,
  nationality VARCHAR(50)
);

ALTER TABLE Author
    ADD COLUMN email VARCHAR(100),
    DROP COLUMN nationality;

ALTER TABLE Author
    ALTER COLUMN name SET NOT NULL,
    ADD CONSTRAINT unique_email UNIQUE (email);

ALTER TABLE Author
    ALTER COLUMN name TYPE TEXT;

ALTER TABLE Author RENAME TO Writer;

CREATE TABLE Book (
  id SERIAL PRIMARY KEY,
  name VARCHAR(200) NOT NULL,
  published_year INTEGER,
  author INTEGER,
  CONSTRAINT fk_author FOREIGN KEY (author) REFERENCES Writer(id)
);

ALTER TABLE Book
    ALTER COLUMN name SET NOT NULL,
    ADD CONSTRAINT unique_book_name UNIQUE (name);

INSERT INTO Writer (name, date_of_birth, email) VALUES
  ('Абай Қунанбаев', '1845-08-10', 'abai@example.com'),
  ('Мухтар Озуев', '1897-09-28', 'mukhtar@example.com');

INSERT INTO Book (name, published_year, author) VALUES
  ('Кара создор', 1890, 1),
  ('Абай жолу', 1942, 2),
  ('Энлик - Кебек', 1917, 2),
  ('Абайдын олондору', 1889, 1),
  ('Кызыл желек', 1933, 2),
  ('Калың мал', 1927, 2);


CREATE TABLE companies (
  id SERIAL PRIMARY KEY,
  company_name VARCHAR(100) NOT NULL,
  industry VARCHAR(100)
);

CREATE TABLE employees (
  id SERIAL PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  position VARCHAR(100),
  salary DECIMAL(10,2),
  company_id INTEGER,
  CONSTRAINT fk_company FOREIGN KEY (company_id) REFERENCES companies(id)
);

ALTER TABLE companies
    ADD COLUMN foundation_date DATE;

ALTER TABLE companies
    RENAME COLUMN industry TO sphere_deyatelnosti;