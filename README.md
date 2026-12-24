<div align="center">

<img src="assets/banner.svg" alt="Shamsi Calendar for Power Query: a Persian (Jalali) date table for Power BI and Excel, showing Farvardin 1405" width="100%">

# Shamsi (Persian / Jalali) Date Table for Power BI and Power Query

**One copy-paste Power Query (M) script that builds a complete Shamsi calendar table, also known as the Persian, Jalali or Solar Hijri calendar, for Power BI and Excel.**

[![Power Query M](https://img.shields.io/badge/Power%20Query-M-F2C811?logo=powerbi&logoColor=black)](ShamsiCalendar.pq)
[![Power BI](https://img.shields.io/badge/Power%20BI-Desktop-F2C811?logo=powerbi&logoColor=black)](#quick-start)
[![Excel](https://img.shields.io/badge/Excel-Power%20Query-217346)](#does-it-work-in-excel)
[![Columns](https://img.shields.io/badge/columns-38-1E88E5)](#columns)
[![Version](https://img.shields.io/badge/version-2.0-1E88E5)](#whats-new-in-v20)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)

**English** · [فارسی](README.fa.md)

</div>

---

Power BI and Excel have no built-in Shamsi calendar. Without a date table that knows
Farvardin from Esfand, you cannot group sales by Shamsi month, show *Azar 1405* on an
axis or compare this Shamsi year with the last one. This script creates that table in
a few seconds. It has no data source to connect to and needs no add-in or custom
function: paste it into a blank query and you have a ready-to-use **Shamsi date table**.

## Features

| | Feature | Description |
|---|---|---|
| 📅 | **Whole Shamsi years** | Set the first and last Shamsi year; the table starts on 1 Farvardin and ends on the last day of Esfand |
| 🔄 | **Gregorian → Shamsi conversion** | Uses the Power Query `fa-IR` culture, so leap years (Esfand 30) are handled for you |
| 🗓️ | **38 ready columns** | Shamsi year, month, day, week, season, half-year, month start/end and Gregorian parts |
| 🔤 | **Persian and English names** | `فروردین` and `Farvardin`, `سه‌شنبه` and `Tuesday`, `پاییز` and `Autumn` |
| ⏱️ | **Relative periods** | `IsToday`, `DayOffset`, `PersianMonthOffset` and `PersianYearOffset` for "this month" or "last year" slicers |
| 🇮🇷 | **Iran settings** | Weeks start on Saturday, Friday is the weekend (configurable), *today* uses Iran time (UTC+03:30) |
| 🧩 | **No dependencies** | One M script; it does not depend on the Windows language or locale settings |

## Quick start

1. Open **Power BI Desktop** → **Home** → **Transform data** to open Power Query Editor.
2. **New Source** → **Blank Query** → **Advanced Editor**.
3. Replace everything with the code in **[`ShamsiCalendar.pq`](ShamsiCalendar.pq)** (use the *Copy raw file* button) and click **Done**.
4. Rename the query to `Date` and click **Close & Apply**.
5. Select the table → **Table tools** → **Mark as date table** → choose `DateString`.

### Settings

Change these lines at the top of the script:

| Setting | Default | Meaning |
|---|---|---|
| `FirstPersianYear` | `1400` | First Shamsi year in the table |
| `LastPersianYear` | `1406` | Last Shamsi year in the table |
| `WeekendDays` | `{Day.Friday}` | Days marked in `IsWeekend`, for example `{Day.Thursday, Day.Friday}` |

## Preview

The table around Nowruz 1405 (selected columns):

| DateString | PersianDateString | PersianDayNameOfWeek | PersianMonthTitle | PersianSeasonTitle | PersianWeekNumberOfYear | PersianMonthDays | IsWeekend |
|---|---|---|---|---|---|---|---|
| 2026-03-18 | 1404/12/27 | چهارشنبه | اسفند | زمستان | 53 | 29 | False |
| 2026-03-19 | 1404/12/28 | پنج‌شنبه | اسفند | زمستان | 53 | 29 | False |
| 2026-03-20 | 1404/12/29 | جمعه | اسفند | زمستان | 53 | 29 | True |
| **2026-03-21** | **1405/01/01** | **شنبه** | **فروردین** | **بهار** | **1** | **31** | **False** |
| 2026-03-22 | 1405/01/02 | یکشنبه | فروردین | بهار | 1 | 31 | False |
| 2026-03-23 | 1405/01/03 | دوشنبه | فروردین | بهار | 1 | 31 | False |

## Columns

Examples are for **2026-12-01 (1405/09/10)**. 🆕 marks columns added in v2.0.

<details open>
<summary><b>Keys</b></summary>

| Column | Type | Example | Description |
|---|---|---|---|
| `DateString` | Date | 2026-12-01 | Gregorian date, one row per day. Use it for relationships and *Mark as date table* |
| `Date_ID` | Whole number | 20261201 | Gregorian date as `yyyyMMdd`, for fact tables with an integer date key |

</details>

<details open>
<summary><b>Shamsi date</b></summary>

| Column | Type | Example | Description |
|---|---|---|---|
| `PersianDateString` | Text | 1405/09/10 | Shamsi date with slashes |
| `PersianDateString1` | Text | 1405-09-10 | Shamsi date with dashes |
| `PersianDate` | Whole number | 14050910 | Shamsi date as a sortable number |
| `PersianYear` | Whole number | 1405 | Shamsi year |
| `PersianMonthNumber` | Whole number | 9 | Month, 1 = Farvardin … 12 = Esfand |
| `PersianDayNumberofMonth` | Whole number | 10 | Day of the month |
| `PersianDayOfYear` 🆕 | Whole number | 256 | Day of the Shamsi year, 1 to 365 (366 in leap years) |
| `PersianDateTitle` 🆕 | Text | 10 آذر 1405 | Date as a readable label |

</details>

<details open>
<summary><b>Shamsi names</b></summary>

| Column | Type | Example | Description |
|---|---|---|---|
| `PersianMonthTitle` | Text | آذر | Month name in Persian |
| `PersianMonthNameEn` | Text | Azar | Month name in English letters |
| `PersianDayNumberofWeek` | Whole number | 4 | Day of the week, شنبه = 1 … جمعه = 7 |
| `PersianDayNameOfWeek` | Text | سه‌شنبه | Day name in Persian |

</details>

<details open>
<summary><b>Shamsi periods</b></summary>

| Column | Type | Example | Description |
|---|---|---|---|
| `PersianWeekNumberOfYear` 🆕 | Whole number | 37 | Week of the Shamsi year. Weeks start on Saturday; week 1 contains 1 Farvardin |
| `PersianQuarterNumber` 🆕 | Whole number | 3 | Quarter, which is also the season (1 = spring) |
| `PersianSeasonTitle` 🆕 | Text | پاییز | Season in Persian |
| `PersianSeasonNameEn` 🆕 | Text | Autumn | Season in English |
| `PersianHalfYearNumber` 🆕 | Whole number | 2 | 1 = first six months (31 days), 2 = last six months |
| `PersianYearMonth` 🆕 | Whole number | 140509 | Year and month as a number, to sort months across years |
| `PersianYearMonthTitle` 🆕 | Text | آذر 1405 | Month label for charts that span several years |
| `PersianYearQuarter` 🆕 | Text | 1405-Q3 | Year and quarter |
| `PersianMonthStartDate` 🆕 | Date | 2026-11-22 | Gregorian date of the first day of the Shamsi month |
| `PersianMonthEndDate` 🆕 | Date | 2026-12-21 | Gregorian date of the last day of the Shamsi month |
| `PersianMonthDays` 🆕 | Whole number | 30 | Days in the Shamsi month: 31, 30, or 29/30 for Esfand |
| `IsPersianLeapYear` 🆕 | True/False | False | True when Esfand has 30 days (1403 in the default range) |
| `IsWeekend` 🆕 | True/False | False | True on the days in the `WeekendDays` setting |

</details>

<details open>
<summary><b>Gregorian</b></summary>

| Column | Type | Example | Description |
|---|---|---|---|
| `EnglishYear` | Whole number | 2026 | Gregorian year |
| `EnglishQuarterNumber` 🆕 | Whole number | 4 | Gregorian quarter |
| `EnglishMonthNumber` | Whole number | 12 | Gregorian month |
| `EnglishMonthTitle` | Text | December | Gregorian month name |
| `EnglishDayNumberofMonth` 🆕 | Whole number | 1 | Day of the Gregorian month |
| `EnglishDayNumberofWeek` | Whole number | 2 | Day of the week, Sunday = 0 … Saturday = 6 |
| `EnglishDayNameofWeek` | Text | Tuesday | Day name in English |

</details>

<details open>
<summary><b>Relative to today</b> (updated on every refresh)</summary>

| Column | Type | Example | Description |
|---|---|---|---|
| `IsToday` 🆕 | True/False | True | True for today's date in Iran time |
| `DayOffset` 🆕 | Whole number | 0 | Days from today: 0 = today, -1 = yesterday, 1 = tomorrow |
| `PersianMonthOffset` 🆕 | Whole number | 0 | Shamsi months from the current month: -1 = last month |
| `PersianYearOffset` 🆕 | Whole number | 0 | Shamsi years from the current year: -1 = last year |

</details>

## Set up the table in Power BI

**Sort by column.** Text columns sort alphabetically by default, so *Aban* would come
before *Farvardin*. Select each text column → **Column tools** → **Sort by column**:

| Column | Sort by |
|---|---|
| `PersianMonthTitle`, `PersianMonthNameEn` | `PersianMonthNumber` |
| `PersianDayNameOfWeek` | `PersianDayNumberofWeek` |
| `PersianSeasonTitle`, `PersianSeasonNameEn` | `PersianQuarterNumber` |
| `PersianYearMonthTitle` | `PersianYearMonth` |
| `PersianDateTitle` | `PersianDate` |
| `EnglishMonthTitle` | `EnglishMonthNumber` |
| `EnglishDayNameofWeek` | `EnglishDayNumberofWeek` |

**Relationships.** Relate your fact table's date column to `DateString`, or its
`yyyyMMdd` integer key to `Date_ID`.

**Hierarchy.** A typical Shamsi hierarchy is `PersianYear` → `PersianSeasonTitle` →
`PersianMonthTitle` → `PersianDayNumberofMonth`.

## FAQ

### How do I convert a Gregorian date to Shamsi in Power Query?

Format the date with the `fa-IR` culture, which uses the Persian (Solar Hijri) calendar:

```powerquery
Date.ToText([Date], "yyyy/MM/dd", "fa-IR")   // 2026-03-21 → "1405/01/01"
```

This script is built on that conversion and derives every other column from it.

### Why are Persian month names in the wrong order?

Power BI sorts text alphabetically. Set **Sort by column** as shown in
[Set up the table in Power BI](#set-up-the-table-in-power-bi).

### How do I use a Thursday and Friday weekend?

Change the setting to `WeekendDays = {Day.Thursday, Day.Friday}`.

### Does the table include official holidays?

No. Many Iranian holidays follow the lunar (Hijri) calendar, so their dates move every
year and are announced officially. Keep a small holiday table (date and name) and merge
it with this table on `DateString`.

### Why use Iran time for *today*?

The Power BI Service runs on UTC. Without the conversion, `IsToday` and the offset columns
would still show yesterday between 00:00 and 03:30 Tehran time.

### Does it work in Excel?

Yes. In Excel, go to **Data** → **Get Data** → **From Other Sources** → **Blank Query**,
open the **Advanced Editor** and paste the code. Version 2.0 was tested in Excel for
Microsoft 365.

## What's new in v2.0

- **21 new columns:** week of year, day of year, season, half-year, year-month, month start and end dates, month length, leap year, weekend flag and relative-to-today columns.
- **Whole Shamsi years:** set `FirstPersianYear` and `LastPersianYear` instead of Gregorian start and end dates.
- **Reliable weekday number:** v1 compared day names with Windows text that uses Arabic letters (`ي`, `ك`). On a system that returns standard Persian letters, `PersianDayNumberofWeek` came back empty. It is now calculated from the date.
- **Correct Persian spelling:** day names use Persian letters and the zero-width non-joiner (`سه‌شنبه`, `پنج‌شنبه`), so they match text typed on a Persian keyboard.
- **Same results in every locale:** English month and day names are always in English, and `EnglishDayNumberofWeek` always starts with Sunday = 0.
- **Compatible:** every v1 column keeps its name, so you can paste v2 over a v1 query. Only the spelling of `PersianDayNameOfWeek` and the default date range change.
- The code moved from `Shamsi Calendar.md` to [`ShamsiCalendar.pq`](ShamsiCalendar.pq).

## Repository structure

```text
├── ShamsiCalendar.pq   The Power Query (M) script
├── assets/             Banner and social preview image
├── README.md           This file (English)
└── README.fa.md        Persian README
```

## Related projects

- **[Report Server Monitoring](https://github.com/MostafaTabiefar/Report-Server-Monitoring)**: Power BI dashboard for usage, access and refreshes on Power BI Report Server
- **[Reporting Service (SSRS) Monitoring](https://github.com/MostafaTabiefar/Reporting-Service-SSRS-Monitoring)**: the same idea for SQL Server Reporting Services
- **[DAX Best Practices](https://github.com/MostafaTabiefar/DAX-Best-Practices)**: DAX patterns for Power BI

## Contributing

Ideas, bug reports and new columns are welcome. Open an
[issue](https://github.com/MostafaTabiefar/Shamsi-Persian-Calendar-in-Power-Query/issues) or send a pull request.
If this table saves you time, a ⭐ helps others find it.

## Author

**Mostafa Tabiefar**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Mostafa%20Tabiefar-0A66C2?logo=linkedin&logoColor=white)](https://linkedin.com/in/mostafa-tabiefar)
[![GitHub](https://img.shields.io/badge/GitHub-MostafaTabiefar-181717?logo=github)](https://github.com/MostafaTabiefar)

## Install the agent skill

```bash
npx skills add MostafaTabiefar/Shamsi-Persian-Calendar-in-Power-Query
```

This adds the skill to Claude Code, Codex, Cursor, Gemini CLI or another agent through the open [skills CLI](https://skills.sh). The skill uses this repository's tools and docs, so also clone the repository (`git clone https://github.com/MostafaTabiefar/Shamsi-Persian-Calendar-in-Power-Query`) and open your agent in that folder.

## License

Released under the [MIT License](LICENSE).

## Use with AI agents

Use the repository skill [$shamsi-powerquery-calendar](.agents/skills/shamsi-powerquery-calendar/SKILL.md) from this checkout with ChatGPT/Codex tools. For a chat without filesystem access, attach the selected instructions and task files instead.

See [AI usage and an example request](docs/using-with-ai.md) for setup, scope and validation limits.
