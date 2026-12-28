DROP TABLE IF EXISTS ElectricVehicleScheme, HeatPumpScheme, TreePlanting;
DROP TABLE IF EXISTS Action, Country_Topic, Event;
DROP TABLE IF EXISTS ClimateInformation, Community;
DROP TABLE IF EXISTS Topic, Country;

CREATE TABLE Topic (
  topicID INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  priority INT,
  costToManage DECIMAL(15,2)
);

INSERT INTO Topic(topicID, name, priority, costToManage) 
VALUES 
(0001, 'RISING_TEMPERATURES', 1, 10000000.00), 
(0002, 'PROMISES_TO_ACTION', 2, 500000.00), 
(0003, 'DELIVERING_CLIMATE_FINANCE', 3, 350000000.00), 
(0004, 'HELPING_COMMUNITIES_ADAPT_TO_WARMER_CLIMATES', 4, 10000000.00), 
(0005, 'CLEAN_ENERGY_TRANSITION', 5, 20000000.00), 
(0006, 'CUTTING_METHANE_EMISSIONS', 6, 4000000.00), 
(0007, 'WASTE_MANAGEMENT', 7, 230000000.00), 
(0008, 'STRENGTHENING_INTERNATIONAL_CLIMATE_COORPERATION', 8, 456000050.12), 
(0009, 'ADAPTATION_FOR_FUTURE', 9, 34500075012.00), 
(0010, 'CLEAN_RIVERS_AND_SEAS', 10, 34224243432.00); 

CREATE TABLE Country (
  countryID INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  population DECIMAL(8,2),
  budget DECIMAL(15,2)
);

INSERT INTO Country(countryID, name, population, budget) 
VALUES 
(0160, 'CHAD', 21.56, NULL),
(0161, 'CENTRAL_AFRICAN_REPUBLIC', 5.7, NULL),
(0162, 'ERITREA', 3.7, NULL),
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
  seaLevel DECIMAL(10,2),
  pollutionLevel INT,
  riverPollution INT,
  emissions DECIMAL(10,2),
  FOREIGN KEY (countryID) REFERENCES Country(countryID)
);

INSERT INTO ClimateInformation(infoID, countryID, recordDate, temperature, seaLevel, pollutionLevel, riverPollution, emissions)
VALUES 
(1500, 0160, '2025-09-01', 28.9, 29600, 89, 90, 2.45),
(1501, 0161, '2025-09-01', 28, 11600, 63, 70, 0.44),
(1502, 0162, '2025-09-01', 18.5, 85300, 64, 78, 0.76),
(1503, 0163, '2025-09-01', 27, 72600, 89, 75, 4.5),
(1504, 0164, '2025-09-01', 27.5, 0, 74, 72, 0.41), 
(1505, 0165, '2025-09-01', 27.5, 56800, 62, 84, 12.9),
(1506, 0166, '2025-09-01', 14.8, 188400, 82, 84, 11.2),
(1507, 0167, '2025-09-01', 29, 41000, 66, 77, 1.37),
(1508, 0168, '2025-09-01', 27.5, 24300, 70, 80, 0.85),
(1509, 0169, '2025-09-01', 29.6, 34300, 57, 81, 7.8);

CREATE TABLE Community (
  communityID INT PRIMARY KEY,
  countryID INT NOT NULL,
  settlementName VARCHAR(50) NOT NULL,
  population DECIMAL(8,2) NOT NULL,
  waterLevel INT,
  airPollution INT,
  waterPollution INT,
  FOREIGN KEY (countryID) REFERENCES Country(countryID),
  CHECK (population > 0)
);

INSERT INTO Community(communityID,countryID,settlementName,population,waterLevel,airPollution,waterPollution)
VALUES 
(9160, 0160, "N'Djamena", 1.09, 18, 89, 72),
(9161, 0161, "Bangui", 1.05, 26, 75, 86),
(9162, 0162, "Asmara", 0.23, 29, 55, 60),
(9163, 0163, "Kinshasa", 17.78, 77, 85, 84),
(9164, 0164, "Bissau", 0.79, 38, 83, 85),
(9165, 0165, "Omdurman", 2.85, 2, 65, 87),
(9166, 0166, "Kabul", 5.1, 15, 63, 90),
(9167, 0167, "Mogadishu", 2.85, 12, 60, 84),
(9168, 0168, "Monrovia", 2.4, 5, 63, 72),
(9169, 0169, "Bamako", 5.2, 22, 54, 83);


CREATE TABLE Event (
  topicID INT PRIMARY KEY,
  startDate DATE,
  endDate DATE,
  typeOfEvent VARCHAR(50),
  location VARCHAR(100),
  FOREIGN KEY (topicID) REFERENCES Topic(topicID),
  CHECK (endDate >= startDate)
);

INSERT INTO Event(topicID, startDate, endDate, typeOfEvent, location)
VALUES
(0002, '2026-12-01', '2026-12-03', 'Conference', 'Antalya'),
(0003, '2027-01-15', '2027-01-18', 'Financial Summit', 'Antalya'),
(0008, '2026-12-03', '2027-01-15', 'International Meeting', 'Antalya'),
(0009, '2027-01-17', '2027-01-25', 'Conference', 'Antalya');

CREATE TABLE Country_Topic (
  countryID INT,
  topicID INT,
  severity INT, 
  PRIMARY KEY (countryID, topicID),
  FOREIGN KEY (countryID) REFERENCES Country(countryID),
  FOREIGN KEY (topicID) REFERENCES Topic(topicID),
  CHECK (0 <= severity <= 10)
);

CREATE TABLE Organisation (
  orgID INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  budget DECIMAL(15,2),
  isGovernment BOOLEAN
);

CREATE TABLE Issue (
  topicID INT PRIMARY KEY,
  category VARCHAR(50),
  communityID INT,
  budgetAllocated DECIMAL(15,2),
  orgID INT,
  FOREIGN KEY (topicID) REFERENCES Topic(topicID),
  FOREIGN KEY (communityID) REFERENCES Community(communityID),
  FOREIGN KEY (orgID) REFERENCES Organisation(orgID)
);

CREATE TABLE Action (
  actionID INT PRIMARY KEY,
  typeOfAction VARCHAR(50) NOT NULL,
  startDate DATE,
  expectedEndDate DATE,
  CHECK (expectedEndDate >= startDate)
);

CREATE TABLE Funding (
  fundingID INT PRIMARY KEY,
  orgID INT NOT NULL,
  countryID INT NOT NULL,
  actionID INT,
  totalBudget DECIMAL(15,2) NOT NULL,
  FOREIGN KEY (orgID) REFERENCES Organisation(orgID),
  FOREIGN KEY (countryID) REFERENCES Country(countryID),
  FOREIGN KEY (actionID) REFERENCES Action(actionID)
);

CREATE TABLE Organisation_Country (
  orgID INT,
  countryID INT,
  PRIMARY KEY (orgID, countryID),
  FOREIGN KEY (orgID) REFERENCES Organisation(orgID),
  FOREIGN KEY (countryID) REFERENCES Country(countryID)
);

CREATE TABLE Action_Issue (
  actionID INT,
  topicID INT,
  PRIMARY KEY (actionID, topicID),
  FOREIGN KEY (actionID) REFERENCES Action(actionID),
  FOREIGN KEY (topicID) REFERENCES Issue(topicID)
);

CREATE TABLE Action_Country (
  actionID INT,
  countryID INT,
  PRIMARY KEY (actionID, countryID),
  FOREIGN KEY (actionID) REFERENCES Action(actionID),
  FOREIGN KEY (countryID) REFERENCES Country(countryID)
);

CREATE TABLE ElectricVehicleScheme (
  actionID INT PRIMARY KEY,
  chargingPoints INT NOT NULL,
  FOREIGN KEY (actionID) REFERENCES Action(actionID)
);

CREATE TABLE HeatPumpScheme (
  actionID INT PRIMARY KEY,
  pumpsInstalled INT NOT NULL,
  FOREIGN KEY (actionID) REFERENCES Action(actionID)
);

CREATE TABLE TreePlanting (
  actionID INT PRIMARY KEY,
  treesPlanted INT NOT NULL,
  FOREIGN KEY (actionID) REFERENCES Action(actionID)
);
INSERT INTO Country_Topic(countryID, topicID, severity)
VALUES
(0160, 0001, 9), 
(0161, 0001, 9),
(0162, 0001, 5),
(0163, 0001, 8),
(0164, 0001, 8),
(0165, 0001, 8),
(0166, 0001, 4),
(0167, 0001, 9),
(0168, 0001, 8),
(0169, 0001, 9), 
--
(0160, 0004, 7),
(0161, 0004, 8),
(0162, 0004, 4),
(0163, 0004, 9),
(0164, 0004, 8),
(0165, 0004, 7),
(0166, 0004, 6),
(0167, 0004, 8),
(0168, 0004, 7),
(0169, 0004, 8),
--
(0160, 0005, 10),
(0161, 0005, 6),
(0162, 0005, 6),
(0163, 0005, 8),
(0164, 0005, 5),
(0165, 0005, 9),
(0166, 0005, 10),
(0167, 0005, 7),
(0168, 0005, 6),
(0169, 0005, 5),
--
(0160, 0006, 7),
(0161, 0006, 5),
(0162, 0006, 5),
(0163, 0006, 8),
(0164, 0006, 5),
(0165, 0006, 10),
(0166, 0006, 10),
(0167, 0006, 6),
(0168, 0006, 5),
(0169, 0006, 8),
--
(0160, 0007, 8),
(0161, 0007, 8),
(0162, 0007, 6),
(0163, 0007, 7),
(0164, 0007, 8),
(0165, 0007, 8),
(0166, 0007, 8),
(0167, 0007, 6),
(0168, 0007, 6),
(0169, 0007, 5),
--
(0160, 0010, 9),
(0161, 0010, 8),
(0162, 0010, 7),
(0163, 0010, 7),
(0164, 0010, 7),
(0165, 0010, 8),
(0166, 0010, 9),
(0167, 0010, 7),
(0168, 0010, 7),
(0169, 0010, 8);

-- Budget is yet to be decided so a placeholder will be put in its place.
-- Population is in millions, meanining Afghanistan has a population of approximately 45.05 million
-- Temperature is in celcius, sea level in cm, pollution and river pollution level is a scale of 0-100, for emmissions Million tonnes CO₂ equivalent
-- Guinea_Bissau's sea level is the atlantic ocean, hence it being 0 metres above sea level.
