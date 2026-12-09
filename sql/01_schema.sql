CREATE DATABASE IF NOT EXISTS MatchArenaDB;

USE MatchArenaDB;

CREATE TABLE Player (
    PlayerID INT AUTO_INCREMENT PRIMARY KEY,
    Username VARCHAR(50) NOT NULL UNIQUE,
    Region VARCHAR(20) NOT NULL,
    SkillRating INT DEFAULT 1000,
    Status VARCHAR(20) DEFAULT 'Offline'
);

CREATE TABLE Matche (
    MatchID INT AUTO_INCREMENT PRIMARY KEY,
    Region VARCHAR(20) NOT NULL,
    FormedAt DATETIME (6) NOT NULL,
    Status VARCHAR(20) DEFAULT 'InProgress'
);

CREATE TABLE MatchmakingQueue (
    QueueEntryID BIGINT AUTO_INCREMENT PRIMARY KEY,
    PlayerID INT NOT NULL,
    Region VARCHAR(20) NOT NULL,
    SkillRating INT NOT NULL,
    JoinedAt DATETIME (6) NOT NULL,
    Status VARCHAR(20) DEFAULT 'Waiting',
    FOREIGN KEY (PlayerID) REFERENCES Player (PlayerID),
    INDEX idx_queue_region_status (Region, Status)
);

CREATE TABLE MatchParticipant (
    ParticipantID INT AUTO_INCREMENT PRIMARY KEY,
    MatchID INT NOT NULL,
    PlayerID INT NOT NULL,
    Team INT NOT NULL,
    FOREIGN KEY (MatchID) REFERENCES Matche (MatchID),
    FOREIGN KEY (PlayerID) REFERENCES Player (PlayerID)
);

CREATE TABLE MatchResult (
    ResultID INT AUTO_INCREMENT PRIMARY KEY,
    MatchID INT NOT NULL,
    WinningTeam INT NOT NULL,
    RecordedAt DATETIME (6) NOT NULL,
    FOREIGN KEY (MatchID) REFERENCES Matche (MatchID)
);

CREATE TABLE LeaderboardEntry (
    EntryID INT AUTO_INCREMENT PRIMARY KEY,
    PlayerID INT NOT NULL,
    SkillRating INT NOT NULL,
    UpdatedAt DATETIME (6) NOT NULL,
    FOREIGN KEY (PlayerID) REFERENCES Player (PlayerID)
);