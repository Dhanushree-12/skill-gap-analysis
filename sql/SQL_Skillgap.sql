CREATE DATABASE SkillGapDBB;
GO

USE SkillGapDBB;
GO

SELECT * FROM sys.tables;

SELECT TOP 10*FROM skill_gap_final;

CREATE TABLE SkillGapAnalysis (
    EmployeeID VARCHAR(20),
    CurrentSkill VARCHAR(100),
    ProficiencyLevel INT,
    ProjectSkillRequired INT,
    GapNumeric INT
);

drop table SkillGapAnalysis;

UPDATE skill_gap_final
SET GapNumeric = 0
WHERE GapNumeric IS NULL;

SELECT 
    CurrentSkill,
    AVG(GapNumeric) AS AvgGap
FROM skill_gap_final
GROUP BY CurrentSkill
ORDER BY AvgGap DESC;

SELECT 
    CurrentSkill,
    COUNT(*) AS TotalEmployees,
    AVG(ProficiencyLevel) AS AvgProficiency,
    AVG(ProjectSkillRequired) AS AvgRequirement,
    AVG(GapNumeric) AS AvgGap
FROM skill_gap_final
GROUP BY CurrentSkill;

SELECT 
    EmployeeID,
    COUNT(*) AS TotalSkills,
    SUM(GapNumeric) AS TotalGap,
    AVG(GapNumeric) AS AvgGap
FROM skill_gap_final
GROUP BY EmployeeID
ORDER BY TotalGap DESC;

SELECT 
    EmployeeID,
    CurrentSkill,
    ProficiencyLevel,
    ProjectSkillRequired,
    GapNumeric
FROM skill_gap_final;

SELECT *
FROM (
    SELECT 
        EmployeeID,
        CurrentSkill,
        GapNumeric,
        RANK() OVER (PARTITION BY EmployeeID ORDER BY GapNumeric DESC) AS RankGap
    FROM skill_gap_final
) A
WHERE RankGap <= 3;
