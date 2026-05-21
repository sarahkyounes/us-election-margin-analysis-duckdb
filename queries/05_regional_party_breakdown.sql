SELECT
    p.year,
    r.region,
    p.party,
    SUM(p.candidate_votes) AS party_votes,
    ROUND(
        100.0 * SUM(p.candidate_votes)
        / SUM(SUM(p.candidate_votes)) OVER (
            PARTITION BY p.year, r.region
        ),
        2
    ) AS regional_two_party_vote_share
FROM presidential_results p
JOIN state_regions r
    ON p.state = r.state
WHERE p.party IN ('DEMOCRAT', 'REPUBLICAN')
GROUP BY p.year, r.region, p.party
ORDER BY p.year, r.region, regional_two_party_vote_share DESC;
