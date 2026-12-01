// =============================================================================
//  Shamsi (Persian / Jalali) Date Table for Power BI and Excel (Power Query M)
//  https://github.com/MostafaTabiefar/Shamsi-Persian-Calendar-in-Power-Query
//  Version 2.0 · MIT License · Mostafa Tabiefar
//
//  How to use: Power Query Editor → New Source → Blank Query → Advanced Editor
//              → replace everything with this code → Done.
//  Then change the settings below and rename the query to "Date".
// =============================================================================
let
    // ── Settings ─────────────────────────────────────────────────────────────
    FirstPersianYear = 1400,            // first Shamsi year in the table (whole year)
    LastPersianYear  = 1406,            // last Shamsi year in the table (whole year)
    WeekendDays      = {Day.Friday},    // e.g. {Day.Thursday, Day.Friday}

    // Today in Iran time (UTC+03:30), so the relative columns are also right
    // when the report refreshes in the Power BI Service (which runs on UTC).
    Today = Date.From(DateTimeZone.RemoveZone(DateTimeZone.SwitchZone(DateTimeZone.UtcNow(), 3, 30))),

    // ── Names: fixed lists, so the result does not depend on Windows settings ─
    PersianMonthNames    = {"فروردین", "اردیبهشت", "خرداد", "تیر", "مرداد", "شهریور", "مهر", "آبان", "آذر", "دی", "بهمن", "اسفند"},
    PersianMonthNamesEn  = {"Farvardin", "Ordibehesht", "Khordad", "Tir", "Mordad", "Shahrivar", "Mehr", "Aban", "Azar", "Dey", "Bahman", "Esfand"},
    PersianDayNames      = {"شنبه", "یکشنبه", "دوشنبه", "سه‌شنبه", "چهارشنبه", "پنج‌شنبه", "جمعه"},
    PersianSeasonNames   = {"بهار", "تابستان", "پاییز", "زمستان"},
    PersianSeasonNamesEn = {"Spring", "Summer", "Autumn", "Winter"},

    // ── 1. One row per day, wide enough to hold whole Shamsi years ───────────
    StartDate = #date(FirstPersianYear + 621, 3, 1),
    EndDate   = #date(LastPersianYear + 622, 3, 31),
    Source    = Table.FromColumns(
                    {List.Dates(StartDate, Duration.Days(EndDate - StartDate) + 1, #duration(1, 0, 0, 0))},
                    type table [DateString = date]),

    // ── 2. Shamsi date parts: the "fa-IR" culture converts Gregorian → Shamsi ─
    Date_ID                 = Table.AddColumn(Source, "Date_ID", each Date.Year([DateString]) * 10000 + Date.Month([DateString]) * 100 + Date.Day([DateString]), Int64.Type),
    PersianDateString1      = Table.AddColumn(Date_ID, "PersianDateString1", each Date.ToText([DateString], "yyyy-MM-dd", "fa-IR"), type text),
    PersianDateString       = Table.AddColumn(PersianDateString1, "PersianDateString", each Text.Replace([PersianDateString1], "-", "/"), type text),
    PersianDate             = Table.AddColumn(PersianDateString, "PersianDate", each Number.FromText(Text.Remove([PersianDateString1], "-")), Int64.Type),
    PersianYear             = Table.AddColumn(PersianDate, "PersianYear", each Number.IntegerDivide([PersianDate], 10000), Int64.Type),
    KeepWholeYears          = Table.SelectRows(PersianYear, each [PersianYear] >= FirstPersianYear and [PersianYear] <= LastPersianYear),
    PersianMonthNumber      = Table.AddColumn(KeepWholeYears, "PersianMonthNumber", each Number.Mod(Number.IntegerDivide([PersianDate], 100), 100), Int64.Type),
    PersianDayNumberofMonth = Table.AddColumn(PersianMonthNumber, "PersianDayNumberofMonth", each Number.Mod([PersianDate], 100), Int64.Type),

    // ── 3. Shamsi names (week starts on Saturday: شنبه = 1 … جمعه = 7) ────────
    PersianMonthTitle      = Table.AddColumn(PersianDayNumberofMonth, "PersianMonthTitle", each PersianMonthNames{[PersianMonthNumber] - 1}, type text),
    PersianMonthNameEn     = Table.AddColumn(PersianMonthTitle, "PersianMonthNameEn", each PersianMonthNamesEn{[PersianMonthNumber] - 1}, type text),
    PersianDayNumberofWeek = Table.AddColumn(PersianMonthNameEn, "PersianDayNumberofWeek", each Date.DayOfWeek([DateString], Day.Saturday) + 1, Int64.Type),
    PersianDayNameOfWeek   = Table.AddColumn(PersianDayNumberofWeek, "PersianDayNameOfWeek", each PersianDayNames{[PersianDayNumberofWeek] - 1}, type text),
    PersianDateTitle       = Table.AddColumn(PersianDayNameOfWeek, "PersianDateTitle", each Text.From([PersianDayNumberofMonth]) & " " & [PersianMonthTitle] & " " & Text.From([PersianYear]), type text),

    // ── 4. Shamsi periods ────────────────────────────────────────────────────
    PersianDayOfYear        = Table.AddColumn(PersianDateTitle, "PersianDayOfYear", each if [PersianMonthNumber] <= 6 then ([PersianMonthNumber] - 1) * 31 + [PersianDayNumberofMonth] else 186 + ([PersianMonthNumber] - 7) * 30 + [PersianDayNumberofMonth], Int64.Type),
    PersianWeekNumberOfYear = Table.AddColumn(PersianDayOfYear, "PersianWeekNumberOfYear", each Number.IntegerDivide([PersianDayOfYear] - 1 + Date.DayOfWeek(Date.AddDays([DateString], 1 - [PersianDayOfYear]), Day.Saturday), 7) + 1, Int64.Type),
    PersianQuarterNumber    = Table.AddColumn(PersianWeekNumberOfYear, "PersianQuarterNumber", each Number.IntegerDivide([PersianMonthNumber] - 1, 3) + 1, Int64.Type),
    PersianSeasonTitle      = Table.AddColumn(PersianQuarterNumber, "PersianSeasonTitle", each PersianSeasonNames{[PersianQuarterNumber] - 1}, type text),
    PersianSeasonNameEn     = Table.AddColumn(PersianSeasonTitle, "PersianSeasonNameEn", each PersianSeasonNamesEn{[PersianQuarterNumber] - 1}, type text),
    PersianHalfYearNumber   = Table.AddColumn(PersianSeasonNameEn, "PersianHalfYearNumber", each if [PersianMonthNumber] <= 6 then 1 else 2, Int64.Type),
    PersianYearMonth        = Table.AddColumn(PersianHalfYearNumber, "PersianYearMonth", each [PersianYear] * 100 + [PersianMonthNumber], Int64.Type),
    PersianYearMonthTitle   = Table.AddColumn(PersianYearMonth, "PersianYearMonthTitle", each [PersianMonthTitle] & " " & Text.From([PersianYear]), type text),
    PersianYearQuarter      = Table.AddColumn(PersianYearMonthTitle, "PersianYearQuarter", each Text.From([PersianYear]) & "-Q" & Text.From([PersianQuarterNumber]), type text),
    // Leap year: day 366 after 1 Farvardin is still in Esfand (Esfand 30)
    IsPersianLeapYear       = Table.AddColumn(PersianYearQuarter, "IsPersianLeapYear", each Date.ToText(Date.AddDays([DateString], 366 - [PersianDayOfYear]), "MM", "fa-IR") = "12", type logical),
    PersianMonthStartDate   = Table.AddColumn(IsPersianLeapYear, "PersianMonthStartDate", each Date.AddDays([DateString], 1 - [PersianDayNumberofMonth]), type date),
    PersianMonthDays        = Table.AddColumn(PersianMonthStartDate, "PersianMonthDays", each if [PersianMonthNumber] <= 6 then 31 else if [PersianMonthNumber] <= 11 then 30 else if [IsPersianLeapYear] then 30 else 29, Int64.Type),
    PersianMonthEndDate     = Table.AddColumn(PersianMonthDays, "PersianMonthEndDate", each Date.AddDays([PersianMonthStartDate], [PersianMonthDays] - 1), type date),
    IsWeekend               = Table.AddColumn(PersianMonthEndDate, "IsWeekend", each List.Contains(WeekendDays, Date.DayOfWeek([DateString], Day.Sunday)), type logical),

    // ── 5. Gregorian parts (English names, Sunday = 0 … Saturday = 6) ────────
    EnglishYear             = Table.AddColumn(IsWeekend, "EnglishYear", each Date.Year([DateString]), Int64.Type),
    EnglishQuarterNumber    = Table.AddColumn(EnglishYear, "EnglishQuarterNumber", each Date.QuarterOfYear([DateString]), Int64.Type),
    EnglishMonthNumber      = Table.AddColumn(EnglishQuarterNumber, "EnglishMonthNumber", each Date.Month([DateString]), Int64.Type),
    EnglishMonthTitle       = Table.AddColumn(EnglishMonthNumber, "EnglishMonthTitle", each Date.ToText([DateString], "MMMM", "en-US"), type text),
    EnglishDayNumberofMonth = Table.AddColumn(EnglishMonthTitle, "EnglishDayNumberofMonth", each Date.Day([DateString]), Int64.Type),
    EnglishDayNumberofWeek  = Table.AddColumn(EnglishDayNumberofMonth, "EnglishDayNumberofWeek", each Date.DayOfWeek([DateString], Day.Sunday), Int64.Type),
    EnglishDayNameofWeek    = Table.AddColumn(EnglishDayNumberofWeek, "EnglishDayNameofWeek", each Date.ToText([DateString], "dddd", "en-US"), type text),

    // ── 6. Relative to today (0 = current, -1 = previous, 1 = next) ──────────
    TodayPersian       = Date.ToText(Today, "yyyy-MM", "fa-IR"),
    TodayPersianYear   = Number.FromText(Text.Start(TodayPersian, 4)),
    TodayPersianMonth  = Number.FromText(Text.End(TodayPersian, 2)),
    IsToday            = Table.AddColumn(EnglishDayNameofWeek, "IsToday", each [DateString] = Today, type logical),
    DayOffset          = Table.AddColumn(IsToday, "DayOffset", each Duration.Days([DateString] - Today), Int64.Type),
    PersianMonthOffset = Table.AddColumn(DayOffset, "PersianMonthOffset", each ([PersianYear] * 12 + [PersianMonthNumber]) - (TodayPersianYear * 12 + TodayPersianMonth), Int64.Type),
    PersianYearOffset  = Table.AddColumn(PersianMonthOffset, "PersianYearOffset", each [PersianYear] - TodayPersianYear, Int64.Type)
in
    PersianYearOffset
