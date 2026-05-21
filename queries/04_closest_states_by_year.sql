WITH state_party_votes AS (
    SELECT
        year,
        state,
        state_po,
        party,
        SUM(candidate_votes) AS party_votes,
        MAX(total_votes) AS total_votes
    FROM presidential_results
    WHERE party IN ('DEMOCRAT', 'REPUBLICAN')
    GROUP BY year, state, state_po, party
),

ranked_state_results AS (
    SELECT
        year,
        state,
        state_po,
        party,
        party_votes,
        total_votes,
        RANK() OVER (
            PARTITION BY year, state
            ORDER BY party_votes DESC
        ) AS party_rank
    FROM state_party_votes
),

state_margins AS (
    SELECT
        year,
        state,
        state_po,
        MAX(CASE WHEN party_rank = 1 THEN party END) AS winning_party,
        ROUND(
            100.0 *
            (
                MAX(CASE WHEN party_rank = 1 THEN party_votes END)
                - MAX(CASE WHEN party_rank = 2 THEN party_votes END)
            )
            / MAX(total_votes),
            2
        ) AS margin_percent
    FROM ranked_state_results
    WHERE party_rank <= 2
    GROUP BY year, state, state_po
),

ranked_closest AS (
    SELECT
        year,
        state,
        state_po,
        winning_party,
        margin_percent,
        RANK() OVER (
            PARTITION BY year
            ORDER BY margin_percent ASC
        ) AS closeness_rank
    FROM state_margins
)

SELECT
    year,
    closeness_rank,
    state,
    state_po,
    winning_party,
    margin_percent
FROM ranked_closest
WHERE closeness_rank <= 5
ORDER BY year, closeness_rank;