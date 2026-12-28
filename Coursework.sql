-- Target DBMS: MySQL
DROP TABLE IF EXISTS ElectricVehicleScheme, HeatPumpScheme, TreePlanting;
DROP TABLE IF EXISTS Action_Issue, Action_Country, Organisation_Country, Funding, Issue;
DROP TABLE IF EXISTS Action, Organisation, Country_Topic, Event;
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
  CHECK (severity BETWEEN 0 AND 10)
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

-- DELETED 0007 lines as limit is 50 rows but we had 60

INSERT INTO Topic (topicID, name, priority, costToManage) VALUES
(11, 'ADAPTATION_WORKSHOP',       11,   200000.00),
(12, 'YOUTH_CLIMATE_FORUM',       12,   150000.00),
(13, 'CLEAN_AIR_SUMMIT',          13,   400000.00),
(14, 'WATER_SECURITY_CONFERENCE', 14,   350000.00),
(15, 'GREEN_TRANSPORT_EXPO',      15,   500000.00),
(16, 'FOREST_PLEDGE_MEETING',     16,   250000.00),
(17, 'DROUGHT',                   17, 80000000.00),
(18, 'FLOODING',                  18, 95000000.00),
(19, 'DEFORESTATION',             19, 60000000.00),
(20, 'AIR_POLLUTION',             20, 70000000.00);

INSERT INTO Event (topicID, startDate, endDate, typeOfEvent, location) VALUES
(11, '2026-11-10', '2026-11-11', 'Workshop',   'Antalya'),
(12, '2026-11-12', '2026-11-13', 'Forum',      'Antalya'),
(13, '2026-11-14', '2026-11-15', 'Conference', 'Antalya'),
(14, '2027-02-03', '2027-02-05', 'Conference', 'Nairobi'),
(15, '2027-03-08', '2027-03-10', 'Exhibition', 'Istanbul'),
(16, '2027-04-20', '2027-04-21', 'Meeting',    'Kinshasa');

INSERT INTO Community (communityID, countryID, settlementName, population, waterLevel, airPollution, waterPollution) VALUES
(9170, 160, 'Moundou', 0.14, 30,  58, 65),
(9171, 165, 'Nyala',   0.56,  6, 110, 70),
(9172, 169, 'Sikasso', 0.23, 40,  45, 55),
(9173, 166, 'Herat',   0.57, 10, 120, 68);

INSERT INTO Organisation (orgID, name, budget, isGovernment) VALUES
( 1, 'UNEP',                        900000000.00, FALSE),
( 2, 'Green Climate Fund',         5000000000.00, FALSE),
( 3, 'World Bank',                 9000000000.00, FALSE),
( 4, 'African Development Bank',   3000000000.00, FALSE),
( 5, 'UNICEF',                      800000000.00, FALSE),
( 6, 'WaterAid',                    150000000.00, FALSE),
( 7, 'Red Cross',                   600000000.00, FALSE),
( 8, 'UK Government',              2000000000.00, TRUE),
( 9, 'Government of Turkiye',       700000000.00, TRUE),
(10, 'Government of Germany',      2500000000.00, TRUE);

INSERT INTO Issue (topicID, category, communityID, budgetAllocated, orgID) VALUES
( 1, 'Temperature', 9160,  5000000.00,  1),
( 4, 'Adaptation',  9161,  4000000.00,  2),
( 5, 'Energy',      9162,  8000000.00,  3),
( 6, 'Emissions',   9163,  2000000.00,  1),
( 7, 'Waste',       9164,  3000000.00,  5),
(10, 'Water',       9165,  9000000.00,  6),
(17, 'Water',       9167,  7000000.00,  7),
(18, 'Disaster',    9169,  6000000.00,  7),
(19, 'Land',        9168,  2500000.00,  4),
(20, 'Air',         9166,  3500000.00, 10);

INSERT INTO Action (actionID, typeOfAction, startDate, expectedEndDate) VALUES
( 1, 'Tree planting',        '2026-01-10', '2028-01-10'),
( 2, 'Solar panels',         '2026-03-01', '2027-03-01'),
( 3, 'Flood barriers',       '2026-05-15', '2029-05-15'),
( 4, 'Clean cooking stoves', '2026-06-01', '2027-06-01'),
( 5, 'River clean-up',       '2026-07-20', '2027-01-20'),
( 6, 'Electric buses',       '2027-01-05', '2030-01-05'),
( 7, 'Recycling centres',    '2027-02-01', '2028-02-01'),
( 8, 'Drought-proof crops',  '2027-03-15', '2029-03-15'),
( 9, 'Water wells',          '2026-09-01', '2027-09-01'),
(10, 'Heat shelters',        '2026-04-01', '2026-10-01');

INSERT INTO Funding (fundingID, orgID, countryID, actionID, totalBudget) VALUES
( 1, 2, 160,  1, 4000000.00),
( 2, 3, 161,  2, 6000000.00),
( 3, 4, 162,  3, 9000000.00),
( 4, 1, 163,  4, 1500000.00),
( 5, 6, 164,  5,  800000.00),
( 6, 3, 165,  6, 7000000.00),
( 7, 8, 166,  7, 2000000.00),
( 8, 2, 160,  8, 5000000.00),
( 9, 6, 163,  9, 1200000.00),
(10, 7, 165, 10,  900000.00);

INSERT INTO Organisation_Country (orgID, countryID) VALUES
(1,163), (2,160), (3,161), (3,165), (4,162),
(5,167), (6,164), (7,165), (8,166), (10,169);

INSERT INTO Action_Issue (actionID, topicID) VALUES
(1,19), (2,5), (3,18), (4,20), (5,10),
(6,20), (7,7), (8,17), (9,17), (10,1);

INSERT INTO Action_Country (actionID, countryID) VALUES
(1,160), (2,161), (3,162), (4,163), (5,164),
(6,165), (7,166), (8,160), (9,163), (10,165);

-- Budget is yet to be decided so a placeholder will be put in its place.
-- Population is in millions, meaning Afghanistan has a population of approximately 45.05 million
-- Temperature is in celcius, sea level in cm, pollution and river pollution level is a scale of 0-100, for emissions Million tonnes CO₂ equivalent
-- Guinea_Bissau's sea level is the atlantic ocean, hence it being 0 metres above sea level.


-- Basic queries 

-- Which conferences start in 2026?
SELECT t.name, e.location, e.startDate 
FROM Event e 
JOIN Topic t ON t.topicID = e.topicID 
WHERE YEAR(e.startDate) = 2026 
AND e.typeOfEvent = 'Conference';

-- Which communities have an air pollution level above 100?

SELECT c.name, m.settlementName, m.airPollution
FROM Community m
JOIN Country c ON c.countryID = m.countryID
WHERE m.airPollution > 100;

-- Which actions last 2 years or more and include the countries which they occurred?

SELECT a.typeOfAction, c.name
FROM Action a 
JOIN Action_Country ac ON a.actionID= ac.actionID
JOIN Country c ON ac.countryID=c.countryID
WHERE TIMESTAMPDIFF(MONTH, a.startDate, a.expectedEndDate)>= 24;

-- Medium queries 

-- Within the same country, which communities have more polluted water than others?
SELECT c.name, a.settlementName AS morePolluted, b.settlementName AS lessPolluted
FROM Community a
JOIN Community b ON a.countryID = b.countryID
AND a.waterPollution > b.waterPollution
JOIN Country c ON c.countryID = a.countryID;

-- Which countries have an average temperature above 20 degrees C?

SELECT c.name, ROUND(AVG(i.temperature), 1) AS avgTemp
FROM Country c
JOIN ClimateInformation i ON i.countryID = c.countryID
GROUP BY c.countryID, c.name
HAVING AVG(i.temperature) > 20;

-- How much has each organisation funded? 
SELECT o.name,
      COUNT(f.fundingID) AS projectsFunded,
      SUM(f.totalBudget) AS totalFunding
FROM Organisation o
LEFT JOIN Funding f ON f.orgID=o.orgID
GROUP BY o.orgID,o.name
ORDER BY totalFunding DESC;

-- Advanced queries 

-- Which countries have received no funding?

SELECT c.name
FROM Country c
WHERE NOT EXISTS (
  SELECT 1 FROM Funding f WHERE f.countryID = c.countryID
);

-- Which countries are most vulnerable?
SELECT c.name,AVG(ct.severity) AS avgSeverity
FROM Country c
JOIN Country_Topic ct ON c.countryID=ct.countryID
GROUP BY c.countryID,c.name
HAVING AVG(ct.severity) > (SELECT AVG(severity) FROM Country_Topic)
ORDER BY avgSeverity DESC;

-- Which communities have above average water pollution and below average water level?

SELECT comm.settlementName, comm.waterPollution, comm.waterLevel
FROM Community comm
WHERE comm.waterPollution > (SELECT AVG(waterPollution) FROM Community) AND comm.waterLevel < (SELECT AVG(waterLevel) FROM Community);

-- In which countries does every recorded topic have a severity of 7 or more?

SELECT c.name
FROM Country c
WHERE NOT EXISTS (
  SELECT 1 
  FROM Country_Topic ct 
  WHERE ct.countryID = c.countryID AND ct.severity <7
);

  
