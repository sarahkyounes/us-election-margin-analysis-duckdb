WITH state_party_share AS (
    SELECT
        year,
        state,
        state_po,
        party,
        ROUND(
            100.0 * SUM(candidate_votes)
            / SUM(SUM(candidate_votes)) OVER (
                PARTITION BY year, state
            ),
            2
        ) AS two_party_vote_share
    FROM presidential_results
    WHERE party IN ('DEMOCRAT', 'REPUBLICAN')
    GROUP BY year, state, state_po, party
),

dem_share AS (
    SELECT
        year,
        state,
        state_po,
        two_party_vote_share AS dem_two_party_share
    FROM state_party_share
    WHERE party = 'DEMOCRAT'
),

shifted AS (
    SELECT
        year,
        state,
        state_po,
        dem_two_party_share,
        LAG(dem_two_party_share) OVER (
            PARTITION BY state
            ORDER BY year
        ) AS previous_dem_share
    FROM dem_share
)

SELECT
    year,
    state,
    state_po,
    dem_two_party_share,
    previous_dem_share,
    ROUND(dem_two_party_share - previous_dem_share, 2) AS dem_shift_from_previous_election
FROM shifted
WHERE previous_dem_share IS NOT NULL
ORDER BY ABS(dem_shift_from_previous_election) DESC;