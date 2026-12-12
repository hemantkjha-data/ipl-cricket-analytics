-- Q1: All-time wins by team (2018-2025)
SELECT winner AS team, COUNT(*) AS wins,
       ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM matches),1) AS win_pct
FROM matches GROUP BY winner ORDER BY wins DESC;
-- Q2: Toss impact — how often does the toss winner win the match?
SELECT ROUND(100.0*SUM(CASE WHEN toss_winner = winner THEN 1 ELSE 0 END)/COUNT(*),1) AS toss_winner_win_pct,
       ROUND(100.0*SUM(CASE WHEN toss_decision = 'bat first' THEN 1 ELSE 0 END)/COUNT(*),1) AS pct_teams_bat_first
FROM matches;
-- Q3: Chase vs defend success
SELECT CASE WHEN winner = chasing_team THEN 'Chasing team won' ELSE 'Batting first team won' END AS result_type,
       COUNT(*) AS matches, ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM matches),1) AS pct
FROM matches GROUP BY result_type ORDER BY matches DESC;
-- Q4: Player of the Match leaderboard
SELECT player_of_match, COUNT(*) AS awards FROM matches
GROUP BY player_of_match ORDER BY awards DESC LIMIT 10;
-- Q5: Wins by season (dominance eras)
SELECT season, winner AS team, COUNT(*) AS wins
FROM matches GROUP BY season, winner ORDER BY season, wins DESC;
-- Q6: Average winning margin by result type
SELECT margin_type, ROUND(AVG(margin_value),1) AS avg_margin, COUNT(*) AS matches
FROM matches GROUP BY margin_type;