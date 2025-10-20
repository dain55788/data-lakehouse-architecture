SHOW CATALOGS;

CREATE SCHEMA iceberg.raw with (LOCATION = 's3a://lakehouse/raw/');

CREATE TABLE iceberg.raw.user_data (
    registration_dttm 	timestamp(6),
		id 			    int,
		first_name 		varchar,
		last_name 		varchar,
		email 			varchar,
		gender 			varchar,
		ip_address 		varchar,
		cc 			    varchar,
		country 		varchar,
		birthdate 		varchar,
		salary 			double,
		title 			varchar,
		comments 		varchar
);

CREATE TABLE hive.raw.user_data_hive (
    registration_dttm 	timestamp,
		id 			    int,
		first_name 		varchar,
		last_name 		varchar,
		email 			varchar,
		gender 			varchar,
		ip_address 		varchar,
		cc 			    varchar,
		country 		varchar,
		birthdate 		varchar,
		salary 			double,
		title 			varchar,
		comments 		varchar
)
WITH (
    external_location='s3a://lakehouse/raw/user_data/',
    format = 'Parquet'
);

INSERT INTO hive.raw.user_data_hive VALUES
(TIMESTAMP '2025-01-01 10:00:00', 1, 'John', 'Doe', 'john@example.com',
 'Male', '192.168.1.1', '1234', 'USA', '1990-01-01', 50000.0, 
 'Engineer', 'Test comment');

INSERT INTO iceberg.raw.user_data
SELECT * FROM hive.raw.user_data_hive;

SELECT * FROM hive.raw.user_data_hive;

SELECT * FROM iceberg.raw.user_data;

DROP TABLE hive.raw.user_data_hive;


