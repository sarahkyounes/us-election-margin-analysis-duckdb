WITH national_margins AS (
    WITH major_party_votes AS (
        SELECT
            year,
            party,
            SUM(candidate_votes) AS party_votes
        FROM presidential_results
        WHERE party IN ('DEMOCRAT', 'REPUBLICAN')
        GROUP BY year, party
    ),

    ranked_parties AS (
        SELECT
            year,
            party,
            party_votes,
            RANK() OVER (
                PARTITION BY year
                ORDER BY party_votes DESC
            ) AS party_rank
        FROM major_party_votes
    )

    SELECT
        year,
        MAX(CASE WHEN party_rank = 1 THEN party END) AS winning_party,
        ROUND(
            100.0 *
            (
                MAX(CASE WHEN party_rank = 1 THEN party_votes END)
                - MAX(CASE WHEN party_rank = 2 THEN party_votes END)
            )
            /
            (
                MAX(CASE WHEN party_rank = 1 THEN party_votes END)
                + MAX(CASE WHEN party_rank = 2 THEN party_votes END)
            ),
            2
        ) AS two_party_margin_percent
    FROM ranked_parties
    WHERE party_rank <= 2
    GROUP BY year
)

SELECT
    year,
    winning_party,
    two_party_margin_percent,
    RANK() OVER (
        ORDER BY two_party_margin_percent ASC
    ) AS closeness_rank_since_1976
FROM national_margins
ORDER BY year DESC;