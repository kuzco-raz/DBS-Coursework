-- Target DBMS: MySQL
SET FOREIGN_KEY_CHECKS = 0; -- this is TEMPORARY code produced by claude - just to get the docker to work in terminal - we will remove this before submission.
DROP TABLE IF EXISTS Country_Topic, Event, Country, Topic;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE Topic (
  topicID INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  priority INT,
  costToManage DECIMAL(12,2)
);

CREATE TABLE Country (
  countryID INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  population INT,
  budget INT
);

CREATE TABLE ClimateInformation (
  infoID INT PRIMARY KEY,
  countryID INT NOT NULL,
  recordDate DATE,
  temperature DECIMAL(4,1),
  seaLevel DECIMAL(6,2),
  pollutionLevel INT,
  riverPollution INT,
  emissions DECIMAL(10,2),
  FOREIGN KEY (countryID) REFERENCES Country(countryID)
);

CREATE TABLE Community (
  communityID INT PRIMARY KEY,
  countryID INT NOT NULL,
  settlementName VARCHAR(50) NOT NULL,
  population INT NOT NULL,
  waterLevel INT,
  cropYield INT,
  airPollution INT,
  waterPollution INT,
  FOREIGN KEY (countryID) REFERENCES Country(countryID),
  CHECK (population > 0)
);

CREATE TABLE Event (
  topicID INT PRIMARY KEY,
  startDate DATE,
  endDate DATE,
  typeOfEvent VARCHAR(50),
  location VARCHAR(100),
  FOREIGN KEY (topicID) REFERENCES Topic(topicID)
);

CREATE TABLE Country_Topic (
  countryID INT,
  topicID INT,
  PRIMARY KEY (countryID, topicID),
  FOREIGN KEY (countryID) REFERENCES Country(countryID),
  FOREIGN KEY (topicID) REFERENCES Topic(topicID)
);
