/*
Project: IT Support Ticket Analytics
Platform: Microsoft SQL Server
Source: IT Support Ticket Data.csv
*/
CREATE DATABASE ITSupportAnalytics;
GO
USE ITSupportAnalytics;
GO

CREATE TABLE dbo.ITSupportTickets (
    OriginalIndex INT NOT NULL PRIMARY KEY,
    Body NVARCHAR(MAX) NULL,
    Department NVARCHAR(150) NOT NULL,
    Priority NVARCHAR(20) NOT NULL,
    Tags NVARCHAR(MAX) NULL,
    BodyLength INT NULL,
    TagCount INT NULL,
    HasDescription NVARCHAR(3) NOT NULL
);
GO

CREATE TABLE dbo.ITSupportTicketTags (
    OriginalIndex INT NOT NULL,
    Tag NVARCHAR(150) NOT NULL,
    CONSTRAINT FK_TicketTags_Tickets FOREIGN KEY (OriginalIndex)
        REFERENCES dbo.ITSupportTickets(OriginalIndex)
);
GO

