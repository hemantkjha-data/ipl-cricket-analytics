# IPL Cricket Analytics
> Eight seasons of IPL-style match data — team dominance, toss impact and chase-vs-defend patterns (SQL).

## Overview
560 matches across eight seasons (2018–2025) are used to test common cricket beliefs with data: Does winning the toss actually matter? Is chasing an advantage? Which franchises dominate across eras, and which players collect Player-of-the-Match awards most consistently?

## Business Questions
1. Which team has won the most matches all-time?
2. How much does winning the toss help?
3. Chasing or batting first — which wins more often?
4. Who tops the Player of the Match leaderboard?

## Dataset
Simulated dataset generated for portfolio purposes (`data/matches.csv`, 560 rows) with IPL-like teams, venues and toss/result structure. Player names are fictional; this is **not** official IPL data and results do not match real matches.

## Tools Used
SQLite (SQL), Python (stdlib query runner), HTML + Chart.js dashboard.

## Key Findings
- Across 560 matches (2018–2025), **Chennai Super Kings** has the most wins (68) in this dataset.
- The toss winner wins **52.0%** of matches — close to a coin flip, so toss is not the decider people assume (Q2).
- Chasing teams win 51.6% of matches vs 48.4% for teams batting first (Q3) — a near-even split with a small chase edge.
- Top Player of the Match: Varun Iyer with 45 awards — consistency, not one big knock, tops this leaderboard.
- Win margins split cleanly: chases are decided by wickets remaining, defends by runs — average margins are in Q6.

## SQL Approach
- All-time wins by team (Q1)
- Toss-winner win % and bat-first preference (Q2)
- Chase vs defend outcomes (Q3)
- Player of the Match leaderboard (Q4)
- Season-by-season winner counts (Q5)
- Average margin by result type (Q6)

## Repository Structure
- `README.md` — this file
- `data/matches.csv` — 560 matches, 2018–2025
- `data/data.db` — SQLite database
- `sql/queries.sql` — 6 analysis queries
- `sql/run_queries.py` — stdlib query runner
- `dashboard/index.html` — interactive dashboard
- `dashboard/agg_data.json` — dashboard aggregates

## How to Run
From the repo root: `python3 sql/run_queries.py`, or open `dashboard/index.html`.

## Recommendations
1. Captains should not over-weight the toss — spend preparation on chase/death-bowling plans instead.
2. Squads that chase well (measured across seasons) are worth a premium at auction.
3. Player-of-the-Match consistency lists are a quick scouting shortlist for fantasy/auction analysis.
