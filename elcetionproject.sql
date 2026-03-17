create database elections;
use elections;
show tables;

CREATE TABLE partywise_results (
    Party VARCHAR(100),
    Won INT,
    Party_ID INT PRIMARY KEY
);

select * from partywise_results;
select count(*) from partywise_results;

LOAD DATA LOCAL INFILE "C:/Users/bropancakes/Desktop/projects/sql/elections/partywise_results.csv"
INTO TABLE partywise_results
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

CREATE TABLE states (
    State_ID VARCHAR(100) PRIMARY KEY,
    state VARCHAR(100)
);

select * from states;
select count(*) from states;

LOAD DATA LOCAL INFILE "C:/Users/bropancakes/Desktop/projects/sql/elections/states.csv"
INTO TABLE states
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

CREATE TABLE statewise_results (
    Constituency VARCHAR(100),
    Const_No INT,
    Parliament_Constituency VARCHAR(100) PRIMARY KEY,
    Leading_Candidate VARCHAR(100),
    Trailing_Candidate VARCHAR(100),
    Margin INT,
    Status VARCHAR(100),
    State_ID VARCHAR(100),
    State VARCHAR(100),
    FOREIGN KEY (State_ID) REFERENCES states(State_ID)
);

select * from statewise_results;
select count(*) from statewise_results;

LOAD DATA LOCAL INFILE "C:/Users/bropancakes/Desktop/projects/sql/elections/statewise_results.csv"
INTO TABLE statewise_results
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

CREATE TABLE constituencywise_results (
    S_No INT,
    Parliament_Constituency VARCHAR(100),
    Constituency_Name VARCHAR(100),
    Winning_Candidate VARCHAR(150),
    Total_Votes INT,
    Margin INT,
    Constituency_ID VARCHAR(100) PRIMARY KEY,
    Party_ID INT,
    FOREIGN KEY (Parliament_Constituency) REFERENCES statewise_results(Parliament_Constituency),
    FOREIGN KEY (Party_ID) REFERENCES partywise_results(Party_ID)
);

select * from constituencywise_results;
select count(*) from constituencywise_results;

LOAD DATA LOCAL INFILE "C:/Users/bropancakes/Desktop/projects/sql/elections/constituencywise_results.csv"
INTO TABLE constituencywise_results
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

CREATE TABLE constituencywise_details (
    S_No INT,
    Candidate VARCHAR(100),
    Party VARCHAR(100),
    EVM_Votes INT,
    Postal_Votes INT,
    Total_Votes INT,
    Percent_of_Votes FLOAT,
    Constituency_ID VARCHAR(100),
    FOREIGN KEY (Constituency_ID) REFERENCES constituencywise_results(Constituency_ID)
);

select * from constituencywise_details;
select count(*) from constituencywise_details;

LOAD DATA LOCAL INFILE "C:/Users/bropancakes/Desktop/projects/sql/elections/constituencywise_details.csv"
INTO TABLE constituencywise_details
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

-- Check current value
SHOW VARIABLES LIKE 'local_infile';

-- Enable globally
SET GLOBAL local_infile = 1;

SHOW CREATE TABLE constituencywise_details;

ALTER TABLE constituencywise_details
DROP FOREIGN KEY constituencywise_details_ibfk_1;

ALTER TABLE constituencywise_results
DROP PRIMARY KEY;

ALTER TABLE constituencywise_results
ADD PRIMARY KEY (Parliament_Constituency, Constituency_ID);

ALTER TABLE constituencywise_results
ADD UNIQUE (Constituency_ID);


ALTER TABLE constituencywise_details
ADD CONSTRAINT fk_constituency_details
FOREIGN KEY (Constituency_ID)
REFERENCES constituencywise_results (Constituency_ID);




