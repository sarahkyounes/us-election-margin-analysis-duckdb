# U.S. Election Margin Analysis with DuckDB

A SQL analytics project that uses DuckDB to analyze U.S. presidential election margins, party strength, swing state behavior, and regional voting coalition changes from 1976 to 2024.

## Overview

This project analyzes how U.S. presidential elections have changed across modern American political history. The project uses structured election data to calculate national popular vote margins, state-level margins, swing state frequency, regional Democratic and Republican vote share, and state-level shifts between election cycles.

The goal is to build a repeatable data workflow that turns public election returns into clear historical and political insights.

## Main Question

How have U.S. presidential election margins, party strength, and regional voting coalitions changed across American elections from 1976 to 2024?

## Research Questions

- Which elections had the closest national popular vote margins?
- Which states had the narrowest margins by election year?
- Which states shifted the most between elections?
- Which regions leaned Democratic or Republican over time?
- Which states acted as swing states across multiple elections?
- How did party coalitions change between historical periods?
- How did 2024 compare to previous elections?

## Tools Used

- DuckDB
- SQL
- Python
- pandas
- CSV data
- GitHub
- VS Code

## Data Sources

### `president_1976_2024.csv`

MIT Election Lab U.S. presidential election return results from 1976 to 2024. The dataset includes election year, state, candidate, party, candidate votes, total votes, and election metadata.

### `state_regions.csv`

A helper reference table that maps each state to a U.S. region. This table supports regional coalition analysis across the Northeast, South, Midwest, and West.

### `sources-president.csv`

A source-reference file documenting state-level election result sources, certification notes, and missing-vote notes.

## Purpose

I built this project because election results are usually presented as isolated headlines, maps, or single-year summaries. I wanted to use SQL to study election competitiveness over time and better understand how national margins, state-level margins, swing states, and regional party coalitions have changed from 1976 to 2024.

This project connects data analytics with civic information by showing how raw election returns can be organized, queried, and turned into historical insight.

## Project Structure

```text
us-election-margin-analysis-duckdb/
│
├── data/
│   ├── president_1976_2024.csv
│   ├── state_regions.csv
│   ├── sources-president.csv
│   └── 2024presgeresults.pdf
│
├── queries/
│   ├── 01_create_tables.sql
│   ├── 02_national_margin_by_year.sql
│   ├── 03_state_margin_by_year.sql
│   ├── 04_closest_states_by_year.sql
│   ├── 05_regional_party_breakdown.sql
│   ├── 06_state_shift_analysis.sql
│   ├── 07_swing_state_frequency.sql
│   └── 08_2024_comparison.sql
│
├── outputs/
│   ├── national_margin_by_year.csv
│   ├── state_margin_by_year.csv
│   ├── closest_states_by_year.csv
│   ├── regional_party_breakdown.csv
│   ├── state_shift_analysis.csv
│   ├── swing_state_frequency.csv
│   └── 2024_comparison.csv
│
├── scripts/
│   ├── build_database.py
│   ├── run_query.py
│   └── export_outputs.py
│
├── screenshots/
│   └── query_output.png
│
├── requirements.txt
├── .gitignore
└── README.md
```

## How to Run

Install dependencies:

```bash
pip install -r requirements.txt
```

Build the DuckDB database:

```bash
python scripts/build_database.py
```

Run a sample query:

```bash
python scripts/run_query.py
```

Export all query outputs:

```bash
python scripts/export_outputs.py
```

## Query Output Preview

![Query Output Screenshot](screenshots/query_output.png)

## Analysis Included

### National Margin by Year

Ranks presidential elections by two-party national popular vote margin to identify the closest national elections from 1976 to 2024.

Output file:

```text
outputs/national_margin_by_year.csv
```

### State Margin by Year

Calculates the winning party, runner-up party, vote totals, and margin percentage for each state in each election year.

Output file:

```text
outputs/state_margin_by_year.csv
```

### Closest States by Year

Identifies the five closest states in each presidential election year.

Output file:

```text
outputs/closest_states_by_year.csv
```

### Regional Party Breakdown

Groups states by region and calculates Democratic and Republican two-party vote share over time.

Output file:

```text
outputs/regional_party_breakdown.csv
```

### State Shift Analysis

Measures how much each state shifted toward or away from the Democratic Party compared with the previous presidential election.

Output file:

```text
outputs/state_shift_analysis.csv
```

### Swing State Frequency

Counts how often each state had a margin under five percentage points, identifying recurring swing states across modern presidential elections.

Output file:

```text
outputs/swing_state_frequency.csv
```

### 2024 Comparison

Compares the 2024 election margin against previous elections in the dataset.

Output file:

```text
outputs/2024_comparison.csv
```

## Findings

- The 2000 election had the closest two-party national popular vote margin in the dataset.
- The 2024 election ranked among the closest national popular vote margins from 1976 to 2024.

## Disclaimer

This project is for educational and analytical purposes only.