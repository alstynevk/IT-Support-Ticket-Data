USE ITSupportAnalytics;
GO

-- Q01. Total number of tickets
SELECT COUNT(*) AS TotalTickets FROM dbo.ITSupportTickets;

-- Q02. Ticket count by priority
SELECT Priority, COUNT(*) AS TicketCount
FROM dbo.ITSupportTickets
GROUP BY Priority
ORDER BY TicketCount DESC;

-- Q03. Ticket count by department
SELECT Department, COUNT(*) AS TicketCount
FROM dbo.ITSupportTickets
GROUP BY Department
ORDER BY TicketCount DESC;

-- Q04. Department and priority matrix
SELECT Department,
       SUM(CASE WHEN Priority='High' THEN 1 ELSE 0 END) AS HighTickets,
       SUM(CASE WHEN Priority='Medium' THEN 1 ELSE 0 END) AS MediumTickets,
       SUM(CASE WHEN Priority='Low' THEN 1 ELSE 0 END) AS LowTickets
FROM dbo.ITSupportTickets
GROUP BY Department
ORDER BY Department;

-- Q05. High-priority tickets by department
SELECT Department, COUNT(*) AS HighPriorityTickets
FROM dbo.ITSupportTickets
WHERE Priority='High'
GROUP BY Department
ORDER BY HighPriorityTickets DESC;

-- Q06. Percentage of tickets by priority
SELECT Priority, COUNT(*) AS TicketCount,
       CAST(100.0*COUNT(*)/SUM(COUNT(*)) OVER() AS DECIMAL(6,2)) AS TicketPercentage
FROM dbo.ITSupportTickets
GROUP BY Priority
ORDER BY TicketCount DESC;

-- Q07. Departments with more than 1,000 tickets
SELECT Department, COUNT(*) AS TicketCount
FROM dbo.ITSupportTickets
GROUP BY Department
HAVING COUNT(*) > 1000
ORDER BY TicketCount DESC;

-- Q08. Average ticket description length by department
SELECT Department, AVG(CAST(BodyLength AS DECIMAL(10,2))) AS AvgDescriptionLength
FROM dbo.ITSupportTickets
GROUP BY Department
ORDER BY AvgDescriptionLength DESC;

-- Q09. Tickets with missing descriptions
SELECT OriginalIndex, Department, Priority
FROM dbo.ITSupportTickets
WHERE Body IS NULL OR LTRIM(RTRIM(Body))='';

-- Q10. Longest ticket descriptions
SELECT TOP 10 OriginalIndex, Department, Priority, BodyLength
FROM dbo.ITSupportTickets
ORDER BY BodyLength DESC;

-- Q11. Shortest non-empty ticket descriptions
SELECT TOP 10 OriginalIndex, Department, Priority, BodyLength
FROM dbo.ITSupportTickets
WHERE BodyLength > 0
ORDER BY BodyLength ASC;

-- Q12. High-priority share by department
SELECT Department,
       COUNT(*) AS TotalTickets,
       SUM(CASE WHEN Priority='High' THEN 1 ELSE 0 END) AS HighTickets,
       CAST(100.0*SUM(CASE WHEN Priority='High' THEN 1 ELSE 0 END)/COUNT(*) AS DECIMAL(6,2)) AS HighPriorityPct
FROM dbo.ITSupportTickets
GROUP BY Department
ORDER BY HighPriorityPct DESC;

-- Q13. Top 15 most frequently used tags
SELECT TOP 15 Tag, COUNT(*) AS TagOccurrences
FROM dbo.ITSupportTicketTags
GROUP BY Tag
ORDER BY TagOccurrences DESC;

-- Q14. Tag frequency by priority
SELECT t.Tag, x.Priority, COUNT(*) AS TicketCount
FROM dbo.ITSupportTicketTags t
JOIN dbo.ITSupportTickets x ON x.OriginalIndex=t.OriginalIndex
GROUP BY t.Tag, x.Priority
ORDER BY t.Tag, TicketCount DESC;

-- Q15. Tickets tagged as Network
SELECT COUNT(DISTINCT OriginalIndex) AS NetworkTickets
FROM dbo.ITSupportTicketTags
WHERE Tag='Network';

-- Q16. Tickets tagged as Billing
SELECT COUNT(DISTINCT OriginalIndex) AS BillingTickets
FROM dbo.ITSupportTicketTags
WHERE Tag='Billing';

-- Q17. Ticket counts by number of tags
SELECT TagCount, COUNT(*) AS TicketCount
FROM dbo.ITSupportTickets
GROUP BY TagCount
ORDER BY TagCount;

-- Q18. Department ranking by ticket volume (window function)
WITH DepartmentVolume AS (
    SELECT Department, COUNT(*) AS TicketCount
    FROM dbo.ITSupportTickets
    GROUP BY Department
)
SELECT Department, TicketCount,
       DENSE_RANK() OVER(ORDER BY TicketCount DESC) AS DepartmentRank
FROM DepartmentVolume
ORDER BY DepartmentRank;

-- Q19. Priority ranking within each department
WITH PriorityCounts AS (
    SELECT Department, Priority, COUNT(*) AS TicketCount
    FROM dbo.ITSupportTickets
    GROUP BY Department, Priority
)
SELECT Department, Priority, TicketCount,
       ROW_NUMBER() OVER(PARTITION BY Department ORDER BY TicketCount DESC) AS PriorityRank
FROM PriorityCounts
ORDER BY Department, PriorityRank;

-- Q20. CTE: departments above the overall average department ticket count
WITH DepartmentVolume AS (
    SELECT Department, COUNT(*) AS TicketCount
    FROM dbo.ITSupportTickets
    GROUP BY Department
),
OverallAverage AS (
    SELECT AVG(CAST(TicketCount AS DECIMAL(12,2))) AS AvgDepartmentTickets
    FROM DepartmentVolume
)
SELECT d.Department, d.TicketCount, a.AvgDepartmentTickets
FROM DepartmentVolume d
CROSS JOIN OverallAverage a
WHERE d.TicketCount > a.AvgDepartmentTickets
ORDER BY d.TicketCount DESC;

-- Q21. Running cumulative ticket volume across ranked departments
WITH DepartmentVolume AS (
    SELECT Department, COUNT(*) AS TicketCount
    FROM dbo.ITSupportTickets
    GROUP BY Department
)
SELECT Department, TicketCount,
       SUM(TicketCount) OVER(ORDER BY TicketCount DESC ROWS UNBOUNDED PRECEDING) AS CumulativeTickets
FROM DepartmentVolume
ORDER BY TicketCount DESC;

-- Q22. Department-level priority distribution using conditional aggregation
SELECT Department,
       CAST(100.0*SUM(CASE WHEN Priority='High' THEN 1 ELSE 0 END)/COUNT(*) AS DECIMAL(6,2)) AS HighPct,
       CAST(100.0*SUM(CASE WHEN Priority='Medium' THEN 1 ELSE 0 END)/COUNT(*) AS DECIMAL(6,2)) AS MediumPct,
       CAST(100.0*SUM(CASE WHEN Priority='Low' THEN 1 ELSE 0 END)/COUNT(*) AS DECIMAL(6,2)) AS LowPct
FROM dbo.ITSupportTickets
GROUP BY Department
ORDER BY HighPct DESC;

-- Q23. Find ticket descriptions containing password-related terms
SELECT OriginalIndex, Department, Priority, Body
FROM dbo.ITSupportTickets
WHERE Body LIKE '%password%' OR Body LIKE '%login%' OR Body LIKE '%sign in%';

-- Q24. Find ticket descriptions containing outage-related terms
SELECT OriginalIndex, Department, Priority, Body
FROM dbo.ITSupportTickets
WHERE Body LIKE '%outage%' OR Body LIKE '%disruption%' OR Body LIKE '%offline%';

-- Q25. Average number of tags per ticket by department
SELECT Department, AVG(CAST(TagCount AS DECIMAL(10,2))) AS AvgTagsPerTicket
FROM dbo.ITSupportTickets
GROUP BY Department
ORDER BY AvgTagsPerTicket DESC;

-- Q26. Tickets with unusually long descriptions (top decile threshold)
WITH TicketLengths AS (
    SELECT OriginalIndex, Department, Priority, BodyLength,
           PERCENT_RANK() OVER(ORDER BY BodyLength) AS LengthPercentile
    FROM dbo.ITSupportTickets
)
SELECT OriginalIndex, Department, Priority, BodyLength
FROM TicketLengths
WHERE LengthPercentile >= 0.90
ORDER BY BodyLength DESC;

-- Q27. Department contribution to total ticket volume
WITH DepartmentVolume AS (
    SELECT Department, COUNT(*) AS TicketCount
    FROM dbo.ITSupportTickets
    GROUP BY Department
)
SELECT Department, TicketCount,
       CAST(100.0*TicketCount/SUM(TicketCount) OVER() AS DECIMAL(6,2)) AS VolumeSharePct
FROM DepartmentVolume
ORDER BY VolumeSharePct DESC;

-- Q28. Identify departments with at least 30% high-priority tickets
SELECT Department, COUNT(*) AS TotalTickets,
       SUM(CASE WHEN Priority='High' THEN 1 ELSE 0 END) AS HighTickets,
       CAST(100.0*SUM(CASE WHEN Priority='High' THEN 1 ELSE 0 END)/COUNT(*) AS DECIMAL(6,2)) AS HighPct
FROM dbo.ITSupportTickets
GROUP BY Department
HAVING 1.0*SUM(CASE WHEN Priority='High' THEN 1 ELSE 0 END)/COUNT(*) >= 0.30
ORDER BY HighPct DESC;

-- Q29. Create a reusable reporting view
CREATE OR ALTER VIEW dbo.vw_DepartmentPrioritySummary AS
SELECT Department,
       COUNT(*) AS TotalTickets,
       SUM(CASE WHEN Priority='High' THEN 1 ELSE 0 END) AS HighTickets,
       SUM(CASE WHEN Priority='Medium' THEN 1 ELSE 0 END) AS MediumTickets,
       SUM(CASE WHEN Priority='Low' THEN 1 ELSE 0 END) AS LowTickets
FROM dbo.ITSupportTickets
GROUP BY Department;
GO

-- Q30. Stored procedure: ticket summary by department
CREATE OR ALTER PROCEDURE dbo.usp_TicketSummaryByDepartment
    @Department NVARCHAR(150) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT Department, Priority, COUNT(*) AS TicketCount
    FROM dbo.ITSupportTickets
    WHERE @Department IS NULL OR Department=@Department
    GROUP BY Department, Priority
    ORDER BY Department, Priority;
END;
GO
-- Example execution:
-- EXEC dbo.usp_TicketSummaryByDepartment @Department='IT Support';
-- EXEC dbo.usp_TicketSummaryByDepartment;
