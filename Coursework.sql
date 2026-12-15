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

INSERT INTO Topic(topicID, name, priority, costToManage) -- Priority and costs are yet to be decided.
VALUES 
(0001, 'RISING_TEMPERATURES', 1, 10000000.00),
(0002, 'PROMISES_TO_ACTION', 2, 500000.00),
(0003, 'DELIVERING_CLIMATE_FINANCE', 3, 350000000.00),
(0004, 'HELPING_COMMUNITIES_ADAPT_TO_WARMER_CLIMATES', 4, 10000000.00),
(0005, 'CLEAN_ENERGY_TRANSITION', 5, 20000000.00),
(0006, 'CUTTING_METHANE_EMISSIONS', 6, 4000000.00),
(0007, 'WASTE_MANAGEMENT', 7, 230000000.00),
(0008, 'STRENGTHENING_INTERNATIONAL_CLIMATE_COORPERATION', 8, 456000050.12),
(0009, 'CREATING_NEW_FARMLAND', 9, 34500075012.00),
(0010, 'CLEAN_RIVERS_AND_SEAS', 10, 34224243432.00);

CREATE TABLE Country (
  countryID INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  population INT,
  budget INT
);

INSERT INTO Country(countryID, name, population, budget) -- Budget is yet to be decided so a placeholder will be put in its place.
VALUES -- Population is in millions, meanining afghanistan has a population of approximately 45.05 million
(0160, 'CHAD', 21.56, NULL),
(0161, 'CENTRAL_AFRICAN_REPUBLIC', 5.7, NULL),
(0162, 'ERITREA', 3,7, NULL),
(0163, 'DEMOCRATIC_REPUBLIC_OF_CONGO', 117.65, NULL),
(0164, 'GUINEA_BISSAU', 2.23, NULL),
(0165, 'SUDAN', 53.28, NULL),
(0166, 'AFGHANISTIAN', 45.05, NULL),
(0167, 'SOMALIA', 20.31, NULL),
(0168, 'LIBERIA', 5.85, NULL),
(0169, 'MALI', 25.93, NULL);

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

INSERT INTO ClimateInformation(infoID, countryID, recordDate, temperature, seaLevel, pollutionLevel, riverPollution, emissions)
VALUES -- Temperature is in celcius, sea level in cm, pollution and river pollution level is a scale of 0-100, for emmissions Million tonnes CO₂ equivalent
(1500, 0160, NULL, 28.9, 29600, 89, 90, 2.45),
(1501, 0161, NULL, 28, 11600, 63, 70, 0.44);
(1502, 0162, NULL, 18.5, 85300, 64, 78, 0.76),
(1503, 0163, NULL, 27, 72600, 89, 75, 4.5),
(1504, 0164, NULL, 27.5, 0, 74, 72, 0.41), -- Guinea_Bissau's sea level is the atlantic ocean, hence it being 0 metres above sea level.
(1505, 0165, NULL, 27.5, 56800, 62, 84, 12.9),
(1506, 0166, NULL, 14.75, 188400, 82, 84, 11.2),
(1507, 0167, NULL, 29, 41000, 66, 77, 1.37),
(1508, 0168, NULL, 27.5, 24300, 70, 80, 0.85),
(1509, 0169, NULL, 29.6, 34300, 57, 81, 7.8);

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







