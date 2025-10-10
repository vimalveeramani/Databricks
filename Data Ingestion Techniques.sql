CTAs:

We can create a table directly from a file using the CREATE TABLE AS SELECT (CTAS) syntax.

-- Drop the table if it exists for demonstration purposes
DROP TABLE IF EXISTS current_employees_ctas;

-- Create the table using CTAS
CREATE TABLE current_employees_ctas
AS
SELECT ID, FirstName, Country, Role 
FROM read_files(
  '/Volumes/dbacademy/' || DA.schema_name || '/myfiles/',
  format => 'csv',
  header => true,
  inferSchema => true
 );

-- Display available tables in your schema
SHOW TABLES;


Upload the file from your local machine to your volume:


UI > Upload > file 


SELECT * 
FROM current_employees_ui;

COPY INTO:

Only new records are appended to the table when using COPY INTO.

%sql
-- Drop the table if it exists for demonstration purposes
DROP TABLE IF EXISTS current_employees_copyinto;

-- Create an empty table with the column data types
CREATE TABLE current_employees_copyinto (
  ID INT,
  FirstName STRING,
  Country STRING,
  Role STRING
);

spark.sql(f'''
COPY INTO current_employees_copyinto
  FROM '/Volumes/dbacademy/{DA.schema_name}/myfiles/'
  FILEFORMAT = CSV
  FORMAT_OPTIONS (
      'header' = 'true', 
      'inferSchema' = 'true'
    )
  ''').display()


  %sql
SELECT * 
FROM current_employees_copyinto;


## Create the new employees2.csv file in your volume
DA.create_employees_csv2()

## View the files in the your myfiles volume
files = dbutils.fs.ls(f'/Volumes/dbacademy/{DA.schema_name}/myfiles')
display(files)


%sql
SELECT 
  ID, 
  FirstName, 
  Country, 
  Role 
FROM read_files(
  '/Volumes/dbacademy/' || DA.schema_name || '/myfiles/employees2.csv',
  format => 'csv',
  header => true,
  inferSchema => true
 );



 spark.sql(f'''
COPY INTO current_employees_copyinto
  FROM '/Volumes/{DA.catalog_name}/{DA.schema_name}/myfiles/'
  FILEFORMAT = CSV
  FORMAT_OPTIONS (
      'header' = 'true', 
      'inferSchema' = 'true'
    )
  ''').display()


%sql
SELECT * 
FROM current_employees_copyinto;


4. AUTO LOADER
NOTE: Auto Loader is outside the scope of this course.

Auto Loader incrementally and efficiently processes new data files as they arrive in cloud storage without any additional setup.