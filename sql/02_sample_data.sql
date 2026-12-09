USE MatchArenaDB;

INSERT INTO Player (Username, Region, SkillRating, Status) VALUES
('ShadowViper', 'NA', 1450, 'Online'),
('NeonStriker', 'NA', 1320, 'Online'),
('FrostByte', 'EU', 1580, 'Online'),
('ApexPredator', 'EU', 1210, 'Offline'),
('KuroBlade', 'APAC', 1640, 'Online'),
('ZenithPro', 'APAC', 1100, 'Online'),
('SolarFlare', 'SA', 1390, 'Offline'),
('PhantomWolf', 'SA', 980, 'Online'),
('DesertHawk', 'ME', 1510, 'Online'),
('IronClad', 'ME', 1275, 'Banned'),
('PulseNova', 'NA', 1410, 'Online'),
('DriftKing', 'APAC', 1190, 'Offline');

INSERT INTO Matche (Region, FormedAt, Status) VALUES
('NA', '2026-12-09 10:00:00.125000', 'Completed'),
('EU', '2026-12-09 10:05:12.450000', 'Completed'),
('APAC', '2026-12-09 10:10:30.780000', 'Completed'),
('SA', '2026-12-09 10:15:45.220000', 'Completed'),
('ME', '2026-12-09 10:20:00.610000', 'Completed'),
('NA', '2026-12-09 10:25:18.330000', 'Completed'),
('EU', '2026-12-09 10:30:05.900000', 'Completed'),
('APAC', '2026-12-09 10:35:22.140000', 'Completed'),
('SA', '2026-12-09 10:40:10.500000', 'InProgress'),
('ME', '2026-12-09 10:45:00.890000', 'InProgress');

INSERT INTO MatchParticipant (MatchID, PlayerID, Team) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(2, 4, 2),
(3, 5, 1),
(3, 6, 2),
(4, 7, 1),
(4, 8, 2),
(5, 9, 1),
(5, 10, 2),
(6, 1, 1),
(6, 11, 2);

INSERT INTO MatchResult (MatchID, WinningTeam, RecordedAt) VALUES
(1, 1, '2026-12-09 10:18:00.100000'),
(2, 2, '2026-12-09 10:22:15.200000'),
(3, 1, '2026-12-09 10:28:40.300000'),
(4, 1, '2026-12-09 10:33:12.400000'),
(5, 2, '2026-12-09 10:38:55.500000'),
(6, 1, '2026-12-09 10:44:20.600000'),
(7, 2, '2026-12-09 10:49:10.700000'),
(8, 1, '2026-12-09 10:55:05.800000'),
(9, 2, '2026-12-09 11:02:30.900000'),
(10, 1, '2026-12-09 11:10:45.950000');

INSERT INTO LeaderboardEntry (PlayerID, SkillRating, UpdatedAt) VALUES
(1, 1475, '2026-12-09 10:18:01.000000'),
(2, 1295, '2026-12-09 10:18:01.000000'),
(3, 1555, '2026-12-09 10:22:16.000000'),
(4, 1235, '2026-12-09 10:22:16.000000'),
(5, 1665, '2026-12-09 10:28:41.000000'),
(6, 1075, '2026-12-09 10:28:41.000000'),
(7, 1415, '2026-12-09 10:33:13.000000'),
(8, 955, '2026-12-09 10:33:13.000000'),
(9, 1485, '2026-12-09 10:38:56.000000'),
(11, 1435, '2026-12-09 10:44:21.000000');

WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 220
)
INSERT INTO MatchmakingQueue (PlayerID, Region, SkillRating, JoinedAt, Status)
SELECT
    ((n - 1) % 12) + 1,
    ELT(((n - 1) % 5) + 1, 'NA', 'EU', 'APAC', 'SA', 'ME'),
    950 + ((n * 37) % 750),
    TIMESTAMPADD(MICROSECOND, n * 500000, '2026-12-09 11:00:00.000000'),
    ELT(((n - 1) % 3) + 1, 'Waiting', 'Matched', 'Canceled')
FROM seq;