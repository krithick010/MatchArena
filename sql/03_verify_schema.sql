USE MatchArenaDB;

INSERT INTO
    Player (Username, Region)
VALUES
    ('VerifyUser1', 'NA');

SELECT
    Username,
    SkillRating,
    Status
FROM
    Player
WHERE
    Username = 'VerifyUser1';

INSERT INTO
    Player (Username, Region)
VALUES
    ('ShadowViper', 'NA');

INSERT INTO
    MatchmakingQueue (PlayerID, Region, SkillRating, JoinedAt)
VALUES
    (1, 'NA', 1450, '2026-12-09 12:00:00.123456');

SELECT
    QueueEntryID,
    JoinedAt,
    Status
FROM
    MatchmakingQueue
WHERE
    JoinedAt = '2026-12-09 12:00:00.123456';

INSERT INTO
    MatchmakingQueue (PlayerID, Region, SkillRating, JoinedAt)
VALUES
    (99999, 'NA', 1450, '2026-12-09 12:00:00.123456');

INSERT INTO
    Matche (Region, FormedAt)
VALUES
    ('NA', '2026-12-09 12:05:00.654321');

SELECT
    MatchID,
    FormedAt,
    Status
FROM
    Matche
WHERE
    FormedAt = '2026-12-09 12:05:00.654321';

INSERT INTO
    MatchParticipant (MatchID, PlayerID, Team)
VALUES
    (99999, 1, 1);

INSERT INTO
    MatchResult (MatchID, WinningTeam, RecordedAt)
VALUES
    (99999, 1, '2026-12-09 12:10:00.000000');

INSERT INTO
    LeaderboardEntry (PlayerID, SkillRating, UpdatedAt)
VALUES
    (99999, 1500, '2026-12-09 12:10:00.000000');

EXPLAIN
SELECT
    *
FROM
    MatchmakingQueue
WHERE
    Region = 'NA'
    AND Status = 'Waiting';

DELETE FROM MatchmakingQueue
WHERE
    JoinedAt = '2026-12-09 12:00:00.123456';

DELETE FROM Matche
WHERE
    FormedAt = '2026-12-09 12:05:00.654321';

DELETE FROM Player
WHERE
    Username = 'VerifyUser1';