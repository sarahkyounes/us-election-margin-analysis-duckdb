import duckdb
from pathlib import Path

def main():
    Path("outputs").mkdir(exist_ok=True)

    con = duckdb.connect("election_margin_analysis.duckdb")

    queries = {
        "national_margin_by_year": "queries/02_national_margin_by_year.sql",
        "state_margin_by_year": "queries/03_state_margin_by_year.sql",
        "closest_states_by_year": "queries/04_closest_states_by_year.sql",
        "regional_party_breakdown": "queries/05_regional_party_breakdown.sql",
        "state_shift_analysis": "queries/06_state_shift_analysis.sql",
        "swing_state_frequency": "queries/07_swing_state_frequency.sql",
        "2024_comparison": "queries/08_2024_comparison.sql",
    }

    for output_name, query_path in queries.items():
        with open(query_path, "r") as file:
            query = file.read().strip().rstrip(";")

        output_path = f"outputs/{output_name}.csv"

        con.execute(f"""
            COPY ({query})
            TO '{output_path}'
            WITH (HEADER, DELIMITER ',');
        """)

        print(f"Exported {output_path}")

    con.close()

if __name__ == "__main__":
    main()