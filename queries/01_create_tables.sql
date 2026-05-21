CREATE OR REPLACE TABLE presidential_results AS
SELECT
    CAST(year AS INTEGER) AS year,
    office,
    state,
    state_po,
    CAST(state_fips AS INTEGER) AS state_fips,
    CAST(state_cen AS INTEGER) AS state_cen,
    CAST(state_ic AS INTEGER) AS state_ic,
    candidate,
    party_detailed,
    party_simplified AS party,
    CAST(writein AS BOOLEAN) AS writein,
    CAST(candidatevotes AS BIGINT) AS candidate_votes,
    CAST(totalvotes AS BIGINT) AS total_votes,
    CAST(version AS VARCHAR) AS version
FROM read_csv_auto('data/president_1976_2024.csv');

CREATE OR REPLACE TABLE state_regions AS
SELECT
    state,
    region
FROM read_csv_auto('data/state_regions.csv');

CREATE OR REPLACE TABLE source_notes AS
SELECT
    State AS state_po,
    Source AS source_url,
    "Is certified?" AS certification_status,
    notes,
    "missing votes?" AS missing_votes_flag
FROM read_csv_auto('data/sources-president.csv');