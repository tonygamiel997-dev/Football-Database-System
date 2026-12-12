CREATE SCHEMA Football_Databasesystem1

Use Football_Databasesystem1

CREATE TABLE Players 
(
    player_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    age INT,
    position VARCHAR(30),
    nationality VARCHAR(50)
);

CREATE TABLE Coaches 
(
    coach_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    nationality VARCHAR(50),
    experience_years INT
);

CREATE TABLE Teams
(
    team_id INT AUTO_INCREMENT PRIMARY KEY,
    team_name VARCHAR(100),
    age_group VARCHAR(30),
    coach_id INT,
    FOREIGN KEY (coach_id) REFERENCES Coaches(coach_id)
);

CREATE TABLE Matches
(
    match_id INT AUTO_INCREMENT PRIMARY KEY,
    opponent VARCHAR(100),
    match_date DATE,
    location VARCHAR(100),
    goals_scored INT,
    goals_conceded INT
);

CREATE TABLE Training
(
    training_id INT AUTO_INCREMENT PRIMARY KEY,
    training_date DATE,
    training_time TIME,
    location VARCHAR(100)
);

CREATE TABLE Player_Team 
(
    player_id INT,
    team_id INT,
    PRIMARY KEY (player_id, team_id),
    FOREIGN KEY (player_id) REFERENCES Players(player_id),
    FOREIGN KEY (team_id) REFERENCES Teams(team_id)
);

SHOW TABLES ;

INSERT INTO Coaches  
(first_name, last_name, nationality, experience_years)
VALUES 

('Paul', 'Miller', 'German', 10),
('Jonas', 'Frank', 'Italien', 15),
('Noah', 'Smith', 'Russian', 11);


SELECT * FROM Coaches;

Insert INTO Players 
(first_name, last_name, age, position, nationality)
VALUES 

('Tony', 'Naim', 18, 'Midfielder', 'Egyptian'),
('Fatio', 'Ali', 19, 'Forward', 'German'),
('Gianni', 'Rossi', 18, 'Defender', 'Italian'),
('Noah', 'Smith', 19, 'Goalkeeper', 'German'),
('Sahin', 'Yilmaz', 18, 'Midfielder', 'Turkish'),
('Adam', 'Brown', 20, 'Forward', 'English'),
('Lucas', 'Weber', 18, 'Midfielder', 'German');

SELECT * From  Players 

INSERT INTO Teams 
(team_name, age_group, coach_id)
VALUES
('BSC Preussen U19', 'U19', 1),
('BSC Preussen U17', 'U17',2),
('BSC Preussen U16', 'U16',3);

SELECT * FROM Teams;

SELECT player_id, first_name, last_name From Players;

INSERT INTO Player_Team 
(player_id, team_id)

VALUES 
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5,2),
(6,2),
(7,3);

Select * from Player_Team;

SELECT
Players.player_id,
Players.first_name,
Players.last_name,
Teams.team_name,
Coaches.first_name AS coach_first_name,
Coaches.last_name AS coach_last_name
From Player_Team
Join Players
ON Player_Team.player_id = Players.player_id
JOIN Teams
ON Player_Team.team_id = Teams.team_id
Join Coaches
On Teams.Coach_id = Coaches.coach_id;

INSERT INTO Matches
(Opponent, match_date, location, goals_scored, goals_conceded)
VALUES 
('HerthaBSC U19','2026-10-10', 'Berlin', 2, 1),
('Union U16','2026-3-14', 'Berlin', 1, 3),
('BFC Dynamo U17','2026-12-12', 'Dresden', 2, 2);

Select * FROM Matches;

SELECT 
match_id, opponent, match_date, location, goals_scored, goals_conceded
FROM Matches
ORDER BY match_date 


INSERT INTO Training
(training_date, training_time, location)
VALUES 
('2026-11-30', '17:00:00', 'Blankenfelde-Mahlow'),
('2026-12-15', '15:00:00', 'Blankenfelde-Mahlow'),
('2026-12-30', '11:00:00', 'Brandenburg Halle');

SELECT * FROM Training;

SELECT 
COUNT(*) AS total_matches,
SUM(CASE WHEN goals_scored > goals_conceded THEN 1 ELSE 0 END) AS WINS,
SUM(CASE WHEN goals_scored < goals_conceded THEN 1 ELSE 0 END) AS LOSES,
SUM(CASE WHEN goals_scored = goals_conceded THEN 1 ELSE 0 END) AS DRAW
FROM Matches; 

SELECT 
SUM(goals_scored) AS total_goals,
SUM(goals_conceded) AS coneded_goals,
AVG(goals_scored) AS average_goals
FROM MATCHES;

SELECT 
Teams.team_name,
COUNT(Player_Team.player_id) AS total_players
FROM Teams
LEFT JOIN Player_team
ON Teams.team_id = Player_Team.team_id
GROUP BY Teams.team_id, Teams.team_name;

SELECT * 
FROM Players
WHERE position = 'Midfielder'; 

SELECT * 
FROM Players 
ORDER BY age DESC LIMIT 1;

UPDATE Players 
SET nationality = 'Egyptian'
WHERE player_id = 1;

DELETE FROM TRAINING
WHERE training_id = 3;
SELECT * FROM TRAINING
 
SELECT *
FROM Players
WHERE player_id = 1;





































