# IT Support Ticket Analytics Portfolio

## Business case
Analyze an IT support ticket dataset to understand ticket demand, priority mix, department workload, and recurring themes. The deliverables demonstrate SQL Server, Excel, and Power BI skills.

## Dataset
- Source file: `IT Support Ticket Data.csv` (provided for this project)
- Records: **29,651**
- Original fields: `Unnamed: 0`, `Body`, `Department`, `Priority`, `Tags`
- Cleaned fields include `OriginalIndex`, `BodyLength`, `TagCount`, and `HasDescription`.

## Data quality and scope
- One missing ticket description was found and standardized to an empty string for analysis; `HasDescription` preserves the missingness flag.
- No fully duplicated rows were found in the source.
- The original index is retained as `OriginalIndex`; it is not represented as a business-generated ticket ID.
- The source has no date/time, ticket status, resolution duration, SLA, assigned agent, customer identifier, or satisfaction score. Therefore this project does not claim monthly trends, resolution performance, SLA compliance, agent productivity, or customer satisfaction.

## Key findings
- Total tickets: **29,651**
- High priority: **11,512**
- Medium priority: **12,126**
- Low priority: **6,013**
- Departments: **10**
- Distinct tags: **1,650**
- Missing descriptions: **1**

## Repository structure
- `data/` — cleaned ticket data, normalized ticket-tag bridge, and summary extracts.
- `sql/` — SQL Server database/table setup and 30 analysis queries including CTEs, window functions, a view, and a stored procedure.
- `excel/` — multi-sheet analysis workbook.
- `power_bi/` — Power BI build guide, DAX measures, and model recommendations.
- `screenshots/` — portfolio charts and query-result preview images.

## SQL Server setup
1. Run `sql/01_Create_Database_and_Tables.sql` in SQL Server Management Studio.
2. Import `data/IT_Support_Tickets_Cleaned.csv` into `dbo.ITSupportTickets`.
3. Import `data/IT_Support_Ticket_Tags.csv` into `dbo.ITSupportTicketTags`.
4. Run `sql/02_30_Analysis_Queries.sql` in sections. The final view and stored procedure statements use `CREATE OR ALTER`.

## Excel
Open `excel/IT_Support_Ticket_Analysis.xlsx`. Sheets include cleaned records, department summary, priority summary, department-priority matrix, tag summary, and KPI summary. Use PivotTables, slicers, and charts for additional exploration.

## Power BI
Follow `power_bi/PowerBI_Build_Guide.md` and import the cleaned CSV and tag bridge. The PNGs in `screenshots/` are portfolio analysis visuals generated from the dataset; they are not screenshots captured from the Power BI Desktop application. Save your actual Power BI report as `.pbix` after building it in Power BI Desktop.

## Business recommendations
1. Review staffing and queue allocation in the highest-volume departments.
2. Establish a triage review for high-priority tickets.
3. Use tag frequency to identify recurring issue themes and knowledge-base opportunities.
4. Improve ticket intake forms to reduce missing or low-information descriptions.
5. Capture ticket timestamps, status changes, assignment, SLA targets, resolution outcomes, and customer feedback in future data collection to enable operational service-level analysis.

## Tools
Microsoft SQL Server, SQL Server Management Studio, Microsoft Excel, Power Query, Microsoft Power BI, DAX, Git, GitHub.

## Portfolio integrity
All counts and charts are calculated from the supplied CSV. Screenshots are generated analytical outputs, not fabricated captures of SQL Server or Power BI interfaces. The `.pbix` file must be created and saved in Power BI Desktop.
