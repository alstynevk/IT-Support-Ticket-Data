# Power BI DAX Measures

Create a table named `ITSupportTickets` from `IT_Support_Tickets_Cleaned.csv`.

```dax
Total Tickets =
COUNTROWS(ITSupportTickets)

High Priority Tickets =
CALCULATE([Total Tickets], ITSupportTickets[Priority] = "High")

Medium Priority Tickets =
CALCULATE([Total Tickets], ITSupportTickets[Priority] = "Medium")

Low Priority Tickets =
CALCULATE([Total Tickets], ITSupportTickets[Priority] = "Low")

High Priority % =
DIVIDE([High Priority Tickets], [Total Tickets], 0)

Average Description Length =
AVERAGE(ITSupportTickets[BodyLength])

Average Tags per Ticket =
AVERAGE(ITSupportTickets[TagCount])

Tickets Missing Description =
CALCULATE([Total Tickets], ITSupportTickets[HasDescription] = "No")

Department Count =
DISTINCTCOUNT(ITSupportTickets[Department])
```

## Recommended report pages
1. **Executive Overview:** Total Tickets, High Priority Tickets, High Priority %, Department Count; priority distribution and tickets by department.
2. **Department Analysis:** Department x Priority matrix, department volume ranking, high-priority share.
3. **Issue Theme Analysis:** Top tags, tag frequency by priority, tag slicer.
4. **Data Quality:** Missing descriptions, description length distribution, tag-count distribution.

## Model
- `ITSupportTickets` (one row per source record; `OriginalIndex` key)
- `ITSupportTicketTags` (one row per ticket-tag association)
- Relationship: `ITSupportTickets[OriginalIndex]` 1:* `ITSupportTicketTags[OriginalIndex]`

Use single-direction filtering from tickets to tags. Do not create time intelligence or SLA measures because date/time and SLA fields are absent.
