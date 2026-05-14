CREATE OR REPLACE TABLE AWS_CUSTOMERLOAD
(
    Id INT,
    Name VARCHAR,
    Age INT,
    Addrress VARCHAR,
    Phno VARCHAR,
    JoiningDate date,
    Runby varchar
);

CREATE OR REPLACE FILE FORMAT STAGE_CSV
  TYPE = 'CSV'
  FIELD_DELIMITER = ','
  SKIP_HEADER = 1   -- This tells Snowflake line 1 is just titles, not data
  NULL_IF = ('NULL', 'null')
  FIELD_OPTIONALLY_ENCLOSED_BY = '"'
  DATE_FORMAT = 'YYYY-MM-DD';
  


CREATE OR REPLACE STAGE EXT_STAGE
FILE_FORMAT=STAGE_CSV
url=''

SHOW STAGES;

SHOW FILE FORMATS;

LIST @EXT_STAGE;

SELECT FROM @EXT_STAGE;

COPY INTO AWS_CUSTOMERLOAD
FROM @EXT_STAGE
credentials=(aws_key_id='' aws_secret_key='');

SELECT * FROM  AWS_CUSTOMERLOAD;

CREATE OR REPLACE storage Integration s3_int
    TYPE=External_stage
    Storage_provider=S3
    enabled=true    
storage_aws_role_arn=''
Storage_allowed_locations=('');


Storage_blocked_locations=()

DESC INTEGRATION S3_int;

CREATE OR REPLACE STAGE S3_STAGE
FILE_FORMAT=STAGE_CSV
Storage_integration=S3_int
URL='';

LIST @S3_STAGE;
