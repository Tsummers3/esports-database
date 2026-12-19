-- CPSI 37503/55543 Database Systems
-- Database Project: Phase II
-- Competitive Esports Team and Match Management System
-- Fictional data only

-- ============ Relations
-- Teams(team_id, team_name, region)  PK: team_id
-- Players(player_id, username, role, team_id)  PK: player_id
-- Tournaments(tournament_id, tournament_name, start_date)  PK: tournament_id
-- Matches(match_id, tournament_id, team1_id, team2_id, winner_id)  PK: match_id
-- Maps(map_id, map_name, game_mode)  PK: map_id
-- MatchMaps(match_map_id, match_id, map_id, winning_team_id)  PK: match_map_id
-- PlayerStats(stat_id, player_id, match_map_id, kills, deaths, assists)  PK: stat_id

-- ============ CREATE TABLE statements
CREATE TABLE Teams (
    team_id INTEGER PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL UNIQUE,
    region VARCHAR(50) NOT NULL
);

CREATE TABLE Tournaments (
    tournament_id INTEGER PRIMARY KEY,
    tournament_name VARCHAR(100) NOT NULL UNIQUE,
    start_date DATE NOT NULL
);

CREATE TABLE Maps (
    map_id INTEGER PRIMARY KEY,
    map_name VARCHAR(100) NOT NULL,
    game_mode VARCHAR(40) NOT NULL,
    UNIQUE (map_name, game_mode)
);

CREATE TABLE Players (
    player_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    role VARCHAR(30) NOT NULL DEFAULT 'Flex' CHECK (role IN ('AR', 'SMG', 'Flex')),
    team_id INTEGER REFERENCES Teams(team_id)
);

CREATE TABLE Matches (
    match_id INTEGER PRIMARY KEY,
    tournament_id INTEGER NOT NULL REFERENCES Tournaments(tournament_id),
    team1_id INTEGER NOT NULL REFERENCES Teams(team_id),
    team2_id INTEGER NOT NULL REFERENCES Teams(team_id),
    winner_id INTEGER REFERENCES Teams(team_id),
    CHECK (team1_id <> team2_id),
    CHECK (winner_id IS NULL OR winner_id IN (team1_id, team2_id))
);

CREATE TABLE MatchMaps (
    match_map_id INTEGER PRIMARY KEY,
    match_id INTEGER NOT NULL REFERENCES Matches(match_id),
    map_id INTEGER NOT NULL REFERENCES Maps(map_id),
    winning_team_id INTEGER REFERENCES Teams(team_id),
    UNIQUE (match_id, map_id)
);

CREATE TABLE PlayerStats (
    stat_id INTEGER PRIMARY KEY,
    player_id INTEGER NOT NULL REFERENCES Players(player_id),
    match_map_id INTEGER NOT NULL REFERENCES MatchMaps(match_map_id),
    kills INTEGER NOT NULL DEFAULT 0 CHECK (kills >= 0),
    deaths INTEGER NOT NULL DEFAULT 0 CHECK (deaths >= 0),
    assists INTEGER NOT NULL DEFAULT 0 CHECK (assists >= 0),
    UNIQUE (player_id, match_map_id)
);

-- ============ INSERT data
INSERT INTO Teams VALUES
(1, 'Atlanta Reign', 'NA'), (2, 'Dallas Titans', 'NA'),
(3, 'London Knights', 'EU'), (4, 'Toronto Wolves', 'NA'),
(5, 'Berlin Falcons', 'EU'), (6, 'Oslo Ravens', 'EU');

INSERT INTO Tournaments VALUES
(1, 'Fall Open', '2026-09-12'),
(2, 'Autumn Cup', '2026-10-03'),
(3, 'Winter Qualifier', '2026-11-15');

INSERT INTO Maps VALUES
(1, 'Harbor', 'Hardpoint'), (2, 'Citadel', 'Search and Destroy'),
(3, 'Market', 'Control'), (4, 'Summit', 'Hardpoint'),
(5, 'Harbor', 'Search and Destroy'), (6, 'Depot', 'Control');

INSERT INTO Players VALUES
(1, 'Blaze', 'SMG', 1), (2, 'Quill', 'AR', 1),
(3, 'Drift', 'SMG', 2), (4, 'Vortex', 'AR', 2),
(5, 'Nova', 'Flex', 3), (6, 'Rift', 'SMG', 3),
(7, 'Echo', 'AR', 4), (8, 'Pulse', 'SMG', 4),
(9, 'Orbit', 'Flex', 5), (10, 'Frost', 'AR', 5),
(11, 'Solo', 'Flex', NULL);

INSERT INTO Matches VALUES
(1, 1, 1, 2, 1), (2, 1, 3, 4, 4),
(3, 1, 1, 4, 4), (4, 2, 2, 3, 2),
(5, 2, 1, 3, 1), (6, 2, 4, 2, 2);

INSERT INTO MatchMaps VALUES
(1, 1, 1, 1), (2, 1, 2, 2), (3, 1, 3, 1),
(4, 2, 1, 4), (5, 2, 2, 3), (6, 3, 4, 4),
(7, 3, 3, 1), (8, 4, 1, 2), (9, 4, 5, 3),
(10, 5, 4, 1), (11, 5, 2, 1), (12, 6, 3, 2);

INSERT INTO PlayerStats VALUES
(1,1,1,26,20,8), (2,2,1,21,18,10), (3,3,1,19,25,6), (4,4,1,17,23,9),
(5,1,2,11,9,3), (6,2,2,9,8,4), (7,3,2,13,10,2), (8,4,2,12,11,5),
(9,1,3,24,17,7), (10,2,3,22,19,8), (11,3,3,18,24,6), (12,4,3,20,22,5),
(13,5,4,20,22,7), (14,6,4,18,23,5), (15,7,4,27,18,9), (16,8,4,25,19,6),
(17,5,5,12,9,3), (18,6,5,10,11,4), (19,7,5,9,12,2), (20,8,5,11,10,4),
(21,1,6,19,23,5), (22,2,6,17,21,6), (23,7,6,28,17,8), (24,8,6,26,18,7),
(25,1,7,23,19,7), (26,2,7,21,18,8), (27,7,7,20,24,6), (28,8,7,19,23,5),
(29,3,8,29,18,9), (30,4,8,24,20,7), (31,5,8,19,25,5), (32,6,8,21,24,6),
(33,3,9,10,8,4), (34,4,9,8,9,3), (35,5,9,11,10,2), (36,6,9,12,9,4),
(37,1,10,30,19,10), (38,2,10,24,20,8), (39,5,10,18,28,5), (40,6,10,21,25,6),
(41,1,11,13,8,4), (42,2,11,10,7,5), (43,5,11,9,12,3), (44,6,11,11,10,3),
(45,7,12,20,24,5), (46,8,12,18,22,6), (47,3,12,27,19,8), (48,4,12,23,20,7);

-- ============ Queries

-- 1. ============ Simple queries

-- 1. Which teams are based in North America?
SELECT team_name FROM Teams WHERE region = 'NA';

-- 2. Which players have the SMG role?
SELECT username FROM Players WHERE role = 'SMG';

-- 3. Which players are SMGs on team 1?
SELECT username FROM Players WHERE role = 'SMG' AND team_id = 1;

-- 4. Which players are ARs or Flex players?
SELECT username FROM Players WHERE role = 'AR' OR role = 'Flex';

-- 5. Which players are not assigned to an AR role?
SELECT username FROM Players WHERE NOT (role = 'AR');

-- 6. Which usernames start with the letter F?
SELECT username FROM Players WHERE username LIKE 'F%';

-- 7. Which tournaments begin after September 2026?
SELECT tournament_name FROM Tournaments WHERE start_date > DATE '2026-09-30';

-- 8. Which player stat lines have at least 25 kills and fewer than 21 deaths?
SELECT player_id, match_map_id, kills, deaths FROM PlayerStats WHERE kills >= 25 AND
    deaths < 21;

-- 2. ============ Multi-relation queries

-- 1. Which players belong to North American teams?
SELECT p.username, t.team_name FROM Players p, Teams t WHERE p.team_id = t.team_id AND
    t.region = 'NA';

-- 2. Which matches took place in the Fall Open?
SELECT m.match_id, t.tournament_name FROM Matches m, Tournaments t WHERE m.tournament_id
    = t.tournament_id AND t.tournament_name = 'Fall Open';

-- 3. Which players scored at least 25 kills on a map?
SELECT p.username, s.kills FROM Players p, PlayerStats s WHERE p.player_id = s.player_id
    AND s.kills >= 25;

-- 4. Which matches include Atlanta Reign as either competing team?
SELECT m.match_id, t.team_name FROM Matches m, Teams t WHERE (m.team1_id = t.team_id OR
    m.team2_id = t.team_id) AND t.team_name = 'Atlanta Reign';

-- 5. Which map results were played in Hardpoint mode?
SELECT mm.match_map_id, mp.map_name FROM MatchMaps mm, Maps mp WHERE mm.map_id =
    mp.map_id AND mp.game_mode = 'Hardpoint';

-- 6. Which players recorded fewer than 10 deaths on a map and are not Flex players?
SELECT p.username, s.deaths FROM Players p, PlayerStats s WHERE p.player_id =
    s.player_id AND s.deaths < 10 AND NOT (p.role = 'Flex');

-- 3. ============ Subqueries

-- 1. Which players belong to a team in the EU? (IN)
SELECT username FROM Players WHERE team_id IN (SELECT team_id FROM Teams WHERE region =
    'EU');

-- 2. Which teams have at least one player? (EXISTS)
SELECT t.team_name FROM Teams t WHERE EXISTS (SELECT 1 FROM Players p WHERE p.team_id =
    t.team_id);

-- 3. Which players have a stat line with more kills than at least one stat line
-- recorded by player 5? (ANY)
SELECT DISTINCT p.username FROM Players p, PlayerStats s WHERE p.player_id = s.player_id
    AND s.kills > ANY (SELECT kills FROM PlayerStats WHERE player_id = 5);

-- 4. Which players have a stat line with more kills than every stat line recorded by
-- player 5? (ALL)
SELECT DISTINCT p.username FROM Players p, PlayerStats s WHERE p.player_id = s.player_id
    AND s.kills > ALL (SELECT kills FROM PlayerStats WHERE player_id = 5);

-- 5. Which players average more than 20 kills per recorded map? (subquery in FROM)
SELECT a.player_id, a.avg_kills FROM (SELECT player_id, AVG(kills) AS avg_kills FROM
    PlayerStats GROUP BY player_id) a WHERE a.avg_kills > 20;

-- 6. Which teams have won at least one match? (IN)
SELECT team_name FROM Teams WHERE team_id IN (SELECT winner_id FROM Matches WHERE
    winner_id IS NOT NULL);

-- 4. ============ Set operations

-- 1. Which teams appear as either team 1 or team 2 in a match? (UNION)
SELECT team1_id AS team_id FROM Matches UNION SELECT team2_id AS team_id FROM Matches;

-- 2. Which teams appear in both the team 1 and team 2 positions? (INTERSECT)
SELECT team1_id AS team_id FROM Matches INTERSECT SELECT team2_id AS team_id FROM
    Matches;

-- 3. Which teams have players but have not won a match? (EXCEPT)
SELECT team_id FROM Players WHERE team_id IS NOT NULL EXCEPT SELECT winner_id FROM
    Matches WHERE winner_id IS NOT NULL;

-- 5. ============ Joins

-- 1. Which players have recorded statistics, using a natural join?
SELECT username, kills, deaths FROM Players NATURAL JOIN PlayerStats;

-- 2. What are the team names of the match winners?
SELECT m.match_id, t.team_name AS winning_team FROM Matches m INNER JOIN Teams t ON
    m.winner_id = t.team_id;

-- 6. ============ Outer joins

-- 1. List every team and its players, including teams without players. (LEFT OUTER
-- JOIN)
SELECT t.team_name, p.username FROM Teams t LEFT OUTER JOIN Players p ON t.team_id =
    p.team_id;

-- 2. List all players and their teams, including unassigned players. (RIGHT OUTER JOIN)
SELECT t.team_name, p.username FROM Teams t RIGHT OUTER JOIN Players p ON t.team_id =
    p.team_id;

-- 3. Show all teams and all players, even when no matching team or player exists. (FULL
-- OUTER JOIN)
SELECT t.team_name, p.username FROM Teams t FULL OUTER JOIN Players p ON t.team_id =
    p.team_id;

-- 7. ============ Aggregation

-- 1. What are the maximum and minimum kills in a single player stat line?
SELECT MAX(kills) AS most_kills, MIN(kills) AS fewest_kills FROM PlayerStats;

-- 2. What are the total kills and average kills per stat line?
SELECT SUM(kills) AS total_kills, ROUND(AVG(kills), 2) AS average_kills FROM
    PlayerStats;

-- 3. Which players have at least three stat lines and average more than 20 kills?
SELECT player_id, COUNT(*) AS maps_played, ROUND(AVG(kills), 2) AS avg_kills FROM
    PlayerStats GROUP BY player_id HAVING COUNT(*) >= 3 AND AVG(kills) > 20;

-- ============ 4. Modifications
-- a. Register a new unassigned player.
INSERT INTO Players (player_id, username) VALUES (12, 'Comet');

-- b. Register a reserve player for each team without a roster.
INSERT INTO Players (player_id, username, team_id)
SELECT 100 + t.team_id, 'Reserve' || t.team_id, t.team_id
FROM Teams t
WHERE NOT EXISTS (SELECT 1 FROM Players p WHERE p.team_id = t.team_id);

-- c. Remove the temporary player Comet.
DELETE FROM Players WHERE player_id = 12;

-- d. Remove unused maps that have never appeared in a match.
DELETE FROM Maps WHERE map_id NOT IN (SELECT map_id FROM MatchMaps);

-- e. Change player 11 to an AR role.
UPDATE Players SET role = 'AR' WHERE player_id = 11;

-- f. Assign unassigned players to Oslo Ravens.
UPDATE Players SET team_id = (SELECT team_id FROM Teams
    WHERE team_name = 'Oslo Ravens') WHERE team_id IS NULL;

-- ============ 5. View
-- Summarize each player's recorded performance, including players without stats.
CREATE VIEW PlayerPerformance AS
SELECT p.player_id, p.username, COUNT(s.stat_id) AS maps_played,
       COALESCE(SUM(s.kills), 0) AS total_kills,
       COALESCE(SUM(s.deaths), 0) AS total_deaths,
       ROUND(SUM(s.kills)::numeric / NULLIF(SUM(s.deaths), 0), 2) AS kd
FROM Players p LEFT JOIN PlayerStats s ON p.player_id = s.player_id
GROUP BY p.player_id, p.username;

-- Which players have a recorded K/D above 1?
SELECT username, kd FROM PlayerPerformance WHERE kd > 1;

-- ============ 6. Transaction
-- Record a new match and its first map together.
BEGIN;
-- Add the match to the Winter Qualifier.
INSERT INTO Matches VALUES (7, 3, 5, 6, 5);
-- Record the map result for that match.
INSERT INTO MatchMaps VALUES (13, 7, 1, 5);
-- Commit both records as a unit.
COMMIT;

-- ============ 7. Function and trigger
-- Return the overall K/D for a given player; NULL if no deaths are recorded.
CREATE OR REPLACE FUNCTION PlayerKD(pid INTEGER) RETURNS NUMERIC AS $$
BEGIN
    RETURN (SELECT kd FROM PlayerPerformance WHERE player_id = pid);
END;
$$ LANGUAGE plpgsql;

-- Show player 1's K/D.
SELECT PlayerKD(1);

-- Reject a map winner that is not one of the two competing teams.
CREATE OR REPLACE FUNCTION ValidateMapWinner() RETURNS TRIGGER AS $$
BEGIN
    IF NEW.winning_team_id IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM Matches m WHERE m.match_id = NEW.match_id
        AND NEW.winning_team_id IN (m.team1_id, m.team2_id)
    ) THEN
        RAISE EXCEPTION 'Map winner must be a competing team';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Apply the validation whenever a map result is inserted or updated.
CREATE TRIGGER MapWinnerCheck
BEFORE INSERT OR UPDATE ON MatchMaps
FOR EACH ROW EXECUTE FUNCTION ValidateMapWinner();

-- Demonstrate an accepted map result.
INSERT INTO MatchMaps VALUES (14, 7, 2, 5);
-- Check the newly recorded result.
SELECT * FROM MatchMaps WHERE match_map_id = 14;
