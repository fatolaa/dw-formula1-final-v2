-- Capa SILVER: tablas tipadas (las llenan los data flows df_silver_* de Data Factory)
CREATE SCHEMA silver;
GO

CREATE TABLE silver.circuits (
    circuitId      INT,
    circuitRef     VARCHAR(50),
    name           VARCHAR(100),
    location       VARCHAR(100),
    country        VARCHAR(50),
    lat            FLOAT,
    lng            FLOAT,
    alt            INT,
    url            VARCHAR(200),
    ubicacion      VARCHAR(200)
);

CREATE TABLE silver.constructors (
    constructorId  INT,
    constructorRef VARCHAR(50),
    name           VARCHAR(100),
    nationality    VARCHAR(50),
    url            VARCHAR(200),
    nombre_nacionalidad VARCHAR(200)
);

CREATE TABLE silver.drivers (
    driverId       INT,
    driverRef      VARCHAR(50),
    number         INT,
    code           VARCHAR(10),
    forename       VARCHAR(50),
    surname        VARCHAR(50),
    dob            DATE,
    nationality    VARCHAR(50),
    url            VARCHAR(200),
    nombre_completo VARCHAR(100),
    anio_nacimiento INT,
    decada_nacimiento INT
);

CREATE TABLE silver.status (
    statusId       INT,
    status         VARCHAR(100),
    categoria      VARCHAR(30)
);

CREATE TABLE silver.races (
    raceId         INT,
    year           INT,
    round          INT,
    circuitId      INT,
    name           VARCHAR(100),
    date           DATE,
    time           TIME,
    url            VARCHAR(200),
    nombre_completo VARCHAR(150),
    mes            INT,
    anio_mes       VARCHAR(10)
);

CREATE TABLE silver.pit_stops (
    raceId         INT,
    driverId       INT,
    stop           INT,
    lap            INT,
    time           TIME,
    duration_seg   FLOAT,
    milliseconds   INT,
    duracion_ms_seg FLOAT,
    es_parada_lenta INT
);

CREATE TABLE silver.results (
    resultId       INT,
    raceId         INT,
    driverId       INT,
    constructorId  INT,
    number         INT,
    grid           INT,
    position       INT,
    positionText   VARCHAR(10),
    positionOrder  INT,
    points         FLOAT,
    laps           INT,
    time           VARCHAR(30),
    milliseconds   INT,
    fastestLap     INT,
    rank           INT,
    fastestLapTime VARCHAR(30),
    fastestLapSpeed FLOAT,
    statusId       INT,
    es_ganador     INT,
    es_podio       INT,
    termino_carrera INT
);
