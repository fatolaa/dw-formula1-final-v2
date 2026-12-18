-- Capa BRONZE: copia fiel de los CSV de RAW, todas las columnas como texto
CREATE SCHEMA bronze;
GO

CREATE TABLE bronze.circuits (
    circuitId   VARCHAR(20),
    circuitRef  VARCHAR(50),
    name        VARCHAR(100),
    location    VARCHAR(100),
    country     VARCHAR(50),
    lat         VARCHAR(30),
    lng         VARCHAR(30),
    alt         VARCHAR(20),
    url         VARCHAR(200)
);

CREATE TABLE bronze.constructors (
    constructorId  VARCHAR(20),
    constructorRef VARCHAR(50),
    name           VARCHAR(100),
    nationality    VARCHAR(50),
    url            VARCHAR(200)
);

CREATE TABLE bronze.drivers (
    driverId    VARCHAR(20),
    driverRef   VARCHAR(50),
    number      VARCHAR(20),
    code        VARCHAR(10),
    forename    VARCHAR(50),
    surname     VARCHAR(50),
    dob         VARCHAR(20),
    nationality VARCHAR(50),
    url         VARCHAR(200)
);

CREATE TABLE bronze.status (
    statusId VARCHAR(20),
    status   VARCHAR(100)
);
