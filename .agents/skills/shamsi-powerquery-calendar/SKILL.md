---
name: shamsi-powerquery-calendar
description: "Create or adapt this repository's Jalali date table in Power Query for Power BI or Excel. Use for Persian year ranges, date keys, weekend settings, sorting and calendar relationships."
---

# Shamsi Power Query Calendar

Use [ShamsiCalendar.pq](../../../ShamsiCalendar.pq) as the source, and [README.md](../../../README.md) for the settings and column contract. Preserve the M script instead of replacing its calendar conversion with approximate arithmetic.

1. Establish the requested first/last Persian year, weekend days and host (Power BI or Excel). Change `FirstPersianYear`, `LastPersianYear` and `WeekendDays` at the top of the source. Reuse defaults when they fit the request.
2. Keep `DateString` as a Gregorian **date** and `Date_ID` as the Gregorian integer key. `PersianDateString` is a display label; it is not the relationship date. Do not change an existing fact's key silently.
3. Preserve the script's Iran-time definition of today and Saturday-based week logic unless the user asks to change them. Relative offset columns update when the query refreshes.
4. Explain Blank Query → Advanced Editor → paste M. In Power BI, mark the table using `DateString` and create the relationship using the actual fact key. Sort Persian month names by `PersianMonthNumber`.
5. Validate one row per Gregorian date, continuous dates, full Persian year boundaries, the final Esfand day in leap and non-leap years, and weekend settings in the target Power Query engine. Do not claim a Python or Gregorian-only check executed M.

Deliver the changed settings or full requested script and the relationship/sort instructions. The calendar does not itself contain official public holidays; a working-day calculation requiring holidays needs an explicit holiday source.

## Repository context

This skill uses the tools and documentation in this repository checkout. Resolve the checkout before running commands and run them from its root. If this skill was copied elsewhere, locate the checkout first; copying this folder alone does not copy the application or its tools. Follow [AGENTS.md](../../../AGENTS.md).

For a chat without repository access, use the attached files, request only the missing source needed for the task, deliver complete proposed files/commands and mark unrun checks pending. Do not claim local execution or live changes from a written example.
