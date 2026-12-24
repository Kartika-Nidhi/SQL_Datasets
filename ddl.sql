CREATE TABLE countries (
    country                    VARCHAR(120) PRIMARY KEY,
    continent                  VARCHAR(40),
    region                     VARCHAR(100),
    subregion                  VARCHAR(100),
    hemisphere                 VARCHAR(32),
    country_population         BIGINT,
    country_gdp_per_capita_usd DECIMAL(14, 2),
    airports_in_country        INTEGER,
    CONSTRAINT chk_countries_population CHECK (country_population IS NULL OR country_population >= 0),
    CONSTRAINT chk_countries_gdp CHECK (country_gdp_per_capita_usd IS NULL OR country_gdp_per_capita_usd >= 0),
    CONSTRAINT chk_countries_airports CHECK (airports_in_country IS NULL OR airports_in_country >= 0)
);

CREATE TABLE top_airlines (
    top_airline                VARCHAR(200) PRIMARY KEY
);

CREATE TABLE airports (
    airport_id                 BIGINT PRIMARY KEY,
    name                       VARCHAR(255) NOT NULL,
    city                       VARCHAR(120),
    country                    VARCHAR(120) NOT NULL,
    iata                       CHAR(3),
    icao                       CHAR(4),
    latitude                   DECIMAL(9, 6) NOT NULL,
    longitude                  DECIMAL(9, 6) NOT NULL,
    altitude_ft                INTEGER,
    tz_offset_hours            DECIMAL(4, 2),
    dst                        VARCHAR(16),
    tz_database                VARCHAR(64),
    type                       VARCHAR(64),
    source                     VARCHAR(64),
    altitude_band              VARCHAR(64),
    has_iata                   BOOLEAN,
    is_scheduled_service       BOOLEAN,
    utc_offset_band            VARCHAR(64),
    capital_distance_km        DECIMAL(10, 2),
    is_near_capital            BOOLEAN,
    name_word_count            INTEGER,
    CONSTRAINT fk_airports_country FOREIGN KEY (country)
        REFERENCES countries (country),
    CONSTRAINT chk_airports_lat CHECK (latitude BETWEEN -90.0 AND 90.0),
    CONSTRAINT chk_airports_lon CHECK (longitude BETWEEN -180.0 AND 180.0),
    CONSTRAINT chk_airports_tz CHECK (tz_offset_hours IS NULL OR tz_offset_hours BETWEEN -14.0 AND 14.0),
    CONSTRAINT chk_airports_cap_dist CHECK (capital_distance_km IS NULL OR capital_distance_km >= 0),
    CONSTRAINT chk_airports_word_cnt CHECK (name_word_count IS NULL OR name_word_count >= 0)
);

CREATE TABLE airport_network_metrics (
    airport_id                     BIGINT PRIMARY KEY,
    n_routes_out                   INTEGER,
    n_routes_in                    INTEGER,
    n_airlines                     INTEGER,
    n_destinations                 INTEGER,
    n_destinations_international   INTEGER,
    n_countries_served             INTEGER,
    n_domestic_routes              INTEGER,
    share_international_pct        DECIMAL(6, 2),
    top_airline                    VARCHAR(200),
    top_airline_routes             INTEGER,
    mean_route_distance_km         DECIMAL(10, 2),
    max_route_distance_km          DECIMAL(10, 2),
    farthest_destination           VARCHAR(120),
    hub_class                      VARCHAR(64),
    routes_per_million_people      DECIMAL(12, 4),
    CONSTRAINT fk_metrics_airport FOREIGN KEY (airport_id)
        REFERENCES airports (airport_id),
    CONSTRAINT fk_metrics_top_airline FOREIGN KEY (top_airline)
        REFERENCES top_airlines (top_airline),
    CONSTRAINT chk_metrics_routes_out CHECK (n_routes_out IS NULL OR n_routes_out >= 0),
    CONSTRAINT chk_metrics_routes_in CHECK (n_routes_in IS NULL OR n_routes_in >= 0),
    CONSTRAINT chk_metrics_airlines CHECK (n_airlines IS NULL OR n_airlines >= 0),
    CONSTRAINT chk_metrics_dest CHECK (n_destinations IS NULL OR n_destinations >= 0),
    CONSTRAINT chk_metrics_dest_intl CHECK (n_destinations_international IS NULL OR n_destinations_international >= 0),
    CONSTRAINT chk_metrics_countries CHECK (n_countries_served IS NULL OR n_countries_served >= 0),
    CONSTRAINT chk_metrics_domestic CHECK (n_domestic_routes IS NULL OR n_domestic_routes >= 0),
    CONSTRAINT chk_metrics_intl_pct CHECK (share_international_pct IS NULL OR share_international_pct BETWEEN 0.0 AND 100.0),
    CONSTRAINT chk_metrics_top_routes CHECK (top_airline_routes IS NULL OR top_airline_routes >= 0),
    CONSTRAINT chk_metrics_mean_dist CHECK (mean_route_distance_km IS NULL OR mean_route_distance_km >= 0),
    CONSTRAINT chk_metrics_max_dist CHECK (max_route_distance_km IS NULL OR max_route_distance_km >= 0),
    CONSTRAINT chk_metrics_rpm CHECK (routes_per_million_people IS NULL OR routes_per_million_people >= 0)
);

CREATE INDEX idx_airports_country ON airports (country);
CREATE INDEX idx_airports_iata ON airports (iata);
CREATE INDEX idx_airports_icao ON airports (icao);
CREATE INDEX idx_metrics_top_airline ON airport_network_metrics (top_airline);
