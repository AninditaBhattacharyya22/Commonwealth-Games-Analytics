-- ============================================================
-- COMMONWEALTH GAMES ANALYTICS
-- SQL ANALYSIS
-- ============================================================


-- ============================================================
-- 1. OVERALL ANALYSIS
-- ============================================================

-- 1.1 Total Medal Records
SELECT COUNT(*) AS total_medal_records
FROM commonwealth_games;


-- 1.2 Overall Medal Distribution
SELECT
    Medal,
    COUNT(*) AS medal_count
FROM commonwealth_games
GROUP BY Medal
ORDER BY medal_count DESC;


-- 1.3 Medal Distribution by Gender
SELECT
    Gender,
    COUNT(*) AS total_medals
FROM commonwealth_games
GROUP BY Gender
ORDER BY total_medals DESC;


-- 1.4 Medals by Commonwealth Games Year
SELECT
    Year,
    COUNT(*) AS total_medals
FROM commonwealth_games
GROUP BY Year
ORDER BY Year;


-- 1.5 Medals by Host City
SELECT
    Host_City,
    COUNT(*) AS total_medals
FROM commonwealth_games
GROUP BY Host_City
ORDER BY total_medals DESC;


-- ============================================================
-- 2. COUNTRY ANALYSIS
-- ============================================================

-- 2.1 Total Medal Records by Country
SELECT
    Team,
    COUNT(*) AS total_medals
FROM commonwealth_games
GROUP BY Team
ORDER BY total_medals DESC;


-- 2.2 Top 10 Medal-Winning Countries
SELECT
    Team,
    COUNT(*) AS total_medals
FROM commonwealth_games
GROUP BY Team
ORDER BY total_medals DESC
LIMIT 10;


-- 2.3 Gold Medals by Country
SELECT
    Team,
    COUNT(*) AS gold_medals
FROM commonwealth_games
WHERE Medal = 'Gold'
GROUP BY Team
ORDER BY gold_medals DESC;


-- 2.4 Top 10 Countries Winning Gold Medals
SELECT
    Team,
    COUNT(*) AS gold_medals
FROM commonwealth_games
WHERE Medal = 'Gold'
GROUP BY Team
ORDER BY gold_medals DESC
LIMIT 10;


-- 2.5 Country Ranking by Total Medals
SELECT
    Team,
    COUNT(*) AS total_medals,
    RANK() OVER (
        ORDER BY COUNT(*) DESC
    ) AS medal_rank
FROM commonwealth_games
GROUP BY Team
ORDER BY medal_rank;


-- ============================================================
-- 3. SPORT AND ATHLETE ANALYSIS
-- ============================================================

-- 3.1 Most Successful Sports Overall
SELECT
    Sport,
    COUNT(*) AS total_medals
FROM commonwealth_games
GROUP BY Sport
ORDER BY total_medals DESC
LIMIT 10;


-- 3.2 Top 10 Medal-Winning Athletes
SELECT
    Athlete,
    COUNT(*) AS total_medals
FROM commonwealth_games
GROUP BY Athlete
ORDER BY total_medals DESC
LIMIT 10;


-- 3.3 Top 10 Athletes by Gold Medals
SELECT
    Athlete,
    COUNT(*) AS gold_medals
FROM commonwealth_games
WHERE Medal = 'Gold'
GROUP BY Athlete
ORDER BY gold_medals DESC
LIMIT 10;


-- ============================================================
-- 4. INDIA ANALYSIS
-- ============================================================

-- 4.1 India's Total Medals by Year
SELECT
    Year,
    COUNT(*) AS total_medals
FROM commonwealth_games
WHERE Country_Code = 'IND'
GROUP BY Year
ORDER BY Year;


-- 4.2 India's Gold Medals by Year
SELECT
    Year,
    COUNT(*) AS gold_medals
FROM commonwealth_games
WHERE Country_Code = 'IND'
AND Medal = 'Gold'
GROUP BY Year
ORDER BY Year;


-- 4.3 India's Medal Distribution
SELECT
    Medal,
    COUNT(*) AS medal_count
FROM commonwealth_games
WHERE Country_Code = 'IND'
GROUP BY Medal
ORDER BY medal_count DESC;


-- 4.4 India's Performance by Sport
SELECT
    Sport,
    COUNT(*) AS total_medals
FROM commonwealth_games
WHERE Country_Code = 'IND'
GROUP BY Sport
ORDER BY total_medals DESC;


-- 4.5 India's Top 10 Sports
SELECT
    Sport,
    COUNT(*) AS total_medals
FROM commonwealth_games
WHERE Country_Code = 'IND'
GROUP BY Sport
ORDER BY total_medals DESC
LIMIT 10;


-- 4.6 India's Gold Medals by Sport
SELECT
    Sport,
    COUNT(*) AS gold_medals
FROM commonwealth_games
WHERE Country_Code = 'IND'
AND Medal = 'Gold'
GROUP BY Sport
ORDER BY gold_medals DESC;


-- 4.7 India's Top Medal-Winning Athletes
SELECT
    Athlete,
    COUNT(*) AS total_medals
FROM commonwealth_games
WHERE Country_Code = 'IND'
GROUP BY Athlete
ORDER BY total_medals DESC
LIMIT 10;
