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
),

top_two AS (
    SELECT *
    FROM ranked_parties
    WHERE party_rank <= 2
)

SELECT
    year,
    MAX(CASE WHEN party_rank = 1 THEN party END) AS national_popular_vote_winner,
    MAX(CASE WHEN party_rank = 1 THEN party_votes END) AS winner_votes,
    MAX(CASE WHEN party_rank = 2 THEN party END) AS runner_up_party,
    MAX(CASE WHEN party_rank = 2 THEN party_votes END) AS runner_up_votes,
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
FROM top_two
GROUP BY year
ORDER BY two_party_margin_percent ASC;