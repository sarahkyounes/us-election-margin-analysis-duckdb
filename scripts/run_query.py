import duckdb

def main():
    con = duckdb.connect("election_margin_analysis.duckdb")

    with open("queries/02_national_margin_by_year.sql", "r") as file:
        query = file.read()

    result = con.execute(query).fetchdf()

    print(result.head(20))

    con.close()

if __name__ == "__main__":
    main()