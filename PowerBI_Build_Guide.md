# Power BI Desktop Build Guide

1. Open Power BI Desktop and select **Get Data > Text/CSV**.
2. Import `data/IT_Support_Tickets_Cleaned.csv` and `data/IT_Support_Ticket_Tags.csv`.
3. In Power Query, confirm data types:
   - OriginalIndex: Whole Number
   - Body: Text
   - Department: Text
   - Priority: Text
   - Tags: Text
   - BodyLength, TagCount: Whole Number
4. Select **Close & Apply**.
5. In Model view, relate `ITSupportTickets[OriginalIndex]` (one) to `ITSupportTicketTags[OriginalIndex]` (many).
6. Add measures from `DAX_Measures.md`.
7. Create report pages described in that file.
8. Add slicers for Department and Priority. Add Tag slicer from the tag bridge if useful.
9. Save as `IT_Support_Ticket_Analytics.pbix` in this folder.
10. Export each report page to PDF or capture screenshots from Power BI Desktop and add them to the repository.

Suggested visuals:
- Cards: Total Tickets, High Priority Tickets, High Priority %, Department Count
- Clustered bar: Ticket Count by Department
- Donut: Priority distribution
- Matrix: Department by Priority
- Bar: Top 15 Tags
- Histogram/column chart: Description length distribution

This repository includes dataset-derived PNG visuals for portfolio presentation. They are not Power BI Desktop screenshots and do not replace the `.pbix` report.
