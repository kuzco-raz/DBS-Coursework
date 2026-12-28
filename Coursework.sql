DROP TABLE IF EXISTS ElectricVehicleScheme, HeatPumpScheme, TreePlanting;
DROP TABLE IF EXISTS Action, Country_Topic, Event;
DROP TABLE IF EXISTS ClimateInformation, Community;
DROP TABLE IF EXISTS Topic, Country;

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
  budget DECIMAL(15,2)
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