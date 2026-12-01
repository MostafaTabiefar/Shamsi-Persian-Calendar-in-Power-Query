<div dir="rtl">

<div align="center">

<img src="assets/banner.svg" alt="تقویم شمسی برای Power Query: جدول تاریخ شمسی (جلالی) برای Power BI و Excel، با نمای ماه فروردین ۱۴۰۵" width="100%">

# جدول تاریخ شمسی (Date Table) برای Power BI و Power Query

**یک اسکریپت Power Query (زبان M) که با یک کپی و پیست، جدول تقویم شمسی کامل (هجری شمسی یا جلالی) برای Power BI و Excel می‌سازد.**

[![Power Query M](https://img.shields.io/badge/Power%20Query-M-F2C811?logo=powerbi&logoColor=black)](ShamsiCalendar.pq)
[![Power BI](https://img.shields.io/badge/Power%20BI-Desktop-F2C811?logo=powerbi&logoColor=black)](#quick-start)
[![Excel](https://img.shields.io/badge/Excel-Power%20Query-217346)](#excel)
[![Columns](https://img.shields.io/badge/columns-38-1E88E5)](#columns)
[![Version](https://img.shields.io/badge/version-2.0-1E88E5)](#changelog)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)

[English](README.md) · **فارسی**

</div>

---

Power BI (پاور بی‌آی) و Excel تقویم شمسی ندارند. بدون جدول تاریخی که فروردین و اسفند را بشناسد، نمی‌توانید فروش را بر اساس ماه شمسی گروه‌بندی کنید، «آذر ۱۴۰۵» را روی محور نمودار نشان دهید یا امسال را با پارسال مقایسه کنید. این اسکریپت این جدول را در چند ثانیه می‌سازد. به هیچ منبع داده‌ای وصل نمی‌شود و افزونه یا تابع سفارشی هم لازم ندارد. کافی است آن را در یک Blank Query قرار دهید تا یک **جدول تاریخ شمسی** آماده داشته باشید.

## امکانات

| | امکان | توضیح |
|---|---|---|
| 📅 | **سال‌های کامل شمسی** | سال شمسی اول و آخر را تعیین کنید؛ جدول از ۱ فروردین شروع می‌شود و در آخرین روز اسفند تمام می‌شود |
| 🔄 | **تبدیل میلادی به شمسی** | با Culture فارسی (`fa-IR`) در Power Query؛ سال‌های کبیسه (۳۰ اسفند) خودکار درست می‌شوند |
| 🗓️ | **۳۸ ستون آماده** | سال، ماه، روز، هفته، فصل، نیمسال، اول و آخر ماه شمسی و اجزای تاریخ میلادی |
| 🔤 | **نام فارسی و انگلیسی** | `فروردین` و `Farvardin`، `سه‌شنبه` و `Tuesday`، `پاییز` و `Autumn` |
| ⏱️ | **دوره‌های نسبی** | `IsToday`، `DayOffset`، `PersianMonthOffset` و `PersianYearOffset` برای اسلایسرهای «این ماه» یا «پارسال» |
| 🇮🇷 | **تنظیمات ایران** | هفته از شنبه شروع می‌شود، جمعه تعطیل است (قابل تغییر) و «امروز» به وقت ایران (UTC+03:30) حساب می‌شود |
| 🧩 | **بدون وابستگی** | فقط یک اسکریپت M؛ به زبان یا تنظیمات منطقه‌ای ویندوز وابسته نیست |

<a name="quick-start"></a>

## شروع سریع

1. در **Power BI Desktop** از منوی **Home** گزینه‌ی **Transform data** را بزنید تا Power Query Editor باز شود.
2. **New Source** ← **Blank Query** ← **Advanced Editor**.
3. همه‌ی متن را با کد فایل **[`ShamsiCalendar.pq`](ShamsiCalendar.pq)** جایگزین کنید (دکمه‌ی *Copy raw file*) و **Done** را بزنید.
4. نام کوئری را `Date` بگذارید و **Close & Apply** را بزنید.
5. جدول را انتخاب کنید ← **Table tools** ← **Mark as date table** ← ستون `DateString`.

### تنظیمات

این خط‌ها در ابتدای اسکریپت هستند:

| تنظیم | پیش‌فرض | توضیح |
|---|---|---|
| `FirstPersianYear` | `1400` | اولین سال شمسی جدول |
| `LastPersianYear` | `1406` | آخرین سال شمسی جدول |
| `WeekendDays` | `{Day.Friday}` | روزهای تعطیل در ستون `IsWeekend`؛ مثلاً `{Day.Thursday, Day.Friday}` |

## نمونه‌ی خروجی

جدول در روزهای نزدیک نوروز ۱۴۰۵ (چند ستون منتخب):

| DateString | PersianDateString | PersianDayNameOfWeek | PersianMonthTitle | PersianSeasonTitle | PersianWeekNumberOfYear | PersianMonthDays | IsWeekend |
|---|---|---|---|---|---|---|---|
| 2026-03-18 | 1404/12/27 | چهارشنبه | اسفند | زمستان | 53 | 29 | False |
| 2026-03-19 | 1404/12/28 | پنج‌شنبه | اسفند | زمستان | 53 | 29 | False |
| 2026-03-20 | 1404/12/29 | جمعه | اسفند | زمستان | 53 | 29 | True |
| **2026-03-21** | **1405/01/01** | **شنبه** | **فروردین** | **بهار** | **1** | **31** | **False** |
| 2026-03-22 | 1405/01/02 | یکشنبه | فروردین | بهار | 1 | 31 | False |
| 2026-03-23 | 1405/01/03 | دوشنبه | فروردین | بهار | 1 | 31 | False |

<a name="columns"></a>

## ستون‌ها

مثال‌ها برای تاریخ **2026-12-01 (۱۰ آذر ۱۴۰۵)** هستند. 🆕 یعنی ستونی که در نسخه‌ی ۲٫۰ اضافه شده است.

<details open>
<summary><b>کلیدها</b></summary>

| ستون | نوع | مثال | توضیح |
|---|---|---|---|
| `DateString` | Date | 2026-12-01 | تاریخ میلادی، یک سطر برای هر روز. برای Relationship و *Mark as date table* از این ستون استفاده کنید |
| `Date_ID` | Whole number | 20261201 | تاریخ میلادی به شکل `yyyyMMdd`، برای جدول‌هایی که کلید تاریخ عددی دارند |

</details>

<details open>
<summary><b>تاریخ شمسی</b></summary>

| ستون | نوع | مثال | توضیح |
|---|---|---|---|
| `PersianDateString` | Text | 1405/09/10 | تاریخ شمسی با اسلش |
| `PersianDateString1` | Text | 1405-09-10 | تاریخ شمسی با خط تیره |
| `PersianDate` | Whole number | 14050910 | تاریخ شمسی به شکل عدد قابل مرتب‌سازی |
| `PersianYear` | Whole number | 1405 | سال شمسی |
| `PersianMonthNumber` | Whole number | 9 | شماره‌ی ماه؛ ۱ = فروردین … ۱۲ = اسفند |
| `PersianDayNumberofMonth` | Whole number | 10 | روز ماه |
| `PersianDayOfYear` 🆕 | Whole number | 256 | چندمین روز سال شمسی؛ ۱ تا ۳۶۵ (در سال کبیسه ۳۶۶) |
| `PersianDateTitle` 🆕 | Text | 10 آذر 1405 | تاریخ به شکل متن خوانا |

</details>

<details open>
<summary><b>نام‌های شمسی</b></summary>

| ستون | نوع | مثال | توضیح |
|---|---|---|---|
| `PersianMonthTitle` | Text | آذر | نام فارسی ماه |
| `PersianMonthNameEn` | Text | Azar | نام ماه با حروف انگلیسی |
| `PersianDayNumberofWeek` | Whole number | 4 | روز هفته؛ شنبه = ۱ … جمعه = ۷ |
| `PersianDayNameOfWeek` | Text | سه‌شنبه | نام فارسی روز هفته |

</details>

<details open>
<summary><b>دوره‌های شمسی</b></summary>

| ستون | نوع | مثال | توضیح |
|---|---|---|---|
| `PersianWeekNumberOfYear` 🆕 | Whole number | 37 | هفته‌ی چندم سال شمسی. هفته از شنبه شروع می‌شود و هفته‌ی ۱ شامل ۱ فروردین است |
| `PersianQuarterNumber` 🆕 | Whole number | 3 | سه‌ماهه، که همان فصل است (۱ = بهار) |
| `PersianSeasonTitle` 🆕 | Text | پاییز | نام فارسی فصل |
| `PersianSeasonNameEn` 🆕 | Text | Autumn | نام انگلیسی فصل |
| `PersianHalfYearNumber` 🆕 | Whole number | 2 | ۱ = شش ماه اول (ماه‌های ۳۱ روزه)، ۲ = شش ماه دوم |
| `PersianYearMonth` 🆕 | Whole number | 140509 | سال و ماه به شکل عدد، برای مرتب‌سازی ماه‌ها در چند سال |
| `PersianYearMonthTitle` 🆕 | Text | آذر 1405 | برچسب ماه برای نمودارهایی که چند سال را نشان می‌دهند |
| `PersianYearQuarter` 🆕 | Text | 1405-Q3 | سال و سه‌ماهه |
| `PersianMonthStartDate` 🆕 | Date | 2026-11-22 | تاریخ میلادی روز اول ماه شمسی |
| `PersianMonthEndDate` 🆕 | Date | 2026-12-21 | تاریخ میلادی روز آخر ماه شمسی |
| `PersianMonthDays` 🆕 | Whole number | 30 | تعداد روزهای ماه شمسی: ۳۱، ۳۰، یا ۲۹/۳۰ برای اسفند |
| `IsPersianLeapYear` 🆕 | True/False | False | اگر اسفند ۳۰ روز داشته باشد True است (در بازه‌ی پیش‌فرض: ۱۴۰۳) |
| `IsWeekend` 🆕 | True/False | False | برای روزهای تنظیم `WeekendDays` مقدار True دارد |

</details>

<details open>
<summary><b>میلادی</b></summary>

| ستون | نوع | مثال | توضیح |
|---|---|---|---|
| `EnglishYear` | Whole number | 2026 | سال میلادی |
| `EnglishQuarterNumber` 🆕 | Whole number | 4 | سه‌ماهه‌ی میلادی |
| `EnglishMonthNumber` | Whole number | 12 | ماه میلادی |
| `EnglishMonthTitle` | Text | December | نام ماه میلادی |
| `EnglishDayNumberofMonth` 🆕 | Whole number | 1 | روز ماه میلادی |
| `EnglishDayNumberofWeek` | Whole number | 2 | روز هفته؛ Sunday = 0 … Saturday = 6 |
| `EnglishDayNameofWeek` | Text | Tuesday | نام انگلیسی روز هفته |

</details>

<details open>
<summary><b>نسبت به امروز</b> (با هر Refresh به‌روز می‌شود)</summary>

| ستون | نوع | مثال | توضیح |
|---|---|---|---|
| `IsToday` 🆕 | True/False | True | برای تاریخ امروز به وقت ایران True است |
| `DayOffset` 🆕 | Whole number | 0 | فاصله تا امروز به روز: ۰ = امروز، ‎-1 = دیروز، ۱ = فردا |
| `PersianMonthOffset` 🆕 | Whole number | 0 | فاصله تا ماه شمسی جاری: ‎-1 = ماه قبل |
| `PersianYearOffset` 🆕 | Whole number | 0 | فاصله تا سال شمسی جاری: ‎-1 = پارسال |

</details>

<a name="setup"></a>

## تنظیم جدول در Power BI

**مرتب‌سازی (Sort by column).** Power BI ستون‌های متنی را به ترتیب حروف الفبا مرتب می‌کند و مثلاً «آبان» قبل از «فروردین» می‌آید. هر ستون متنی را انتخاب کنید ← **Column tools** ← **Sort by column**:

| ستون | مرتب‌سازی بر اساس |
|---|---|
| `PersianMonthTitle`، `PersianMonthNameEn` | `PersianMonthNumber` |
| `PersianDayNameOfWeek` | `PersianDayNumberofWeek` |
| `PersianSeasonTitle`، `PersianSeasonNameEn` | `PersianQuarterNumber` |
| `PersianYearMonthTitle` | `PersianYearMonth` |
| `PersianDateTitle` | `PersianDate` |
| `EnglishMonthTitle` | `EnglishMonthNumber` |
| `EnglishDayNameofWeek` | `EnglishDayNumberofWeek` |

**Relationship.** ستون تاریخ جدول Fact را به `DateString` وصل کنید، یا اگر کلید تاریخ عددی (`yyyyMMdd`) دارید، به `Date_ID`.

**Hierarchy.** یک سلسله‌مراتب رایج شمسی: `PersianYear` ← `PersianSeasonTitle` ← `PersianMonthTitle` ← `PersianDayNumberofMonth`.

## پرسش‌های رایج

### چطور در Power Query تاریخ میلادی را به شمسی تبدیل کنم؟

تاریخ را با Culture فارسی (`fa-IR`) به متن تبدیل کنید. این Culture از تقویم هجری شمسی استفاده می‌کند:

<div dir="ltr">

```powerquery
Date.ToText([Date], "yyyy/MM/dd", "fa-IR")   // 2026-03-21 → "1405/01/01"
```

</div>

این اسکریپت بر پایه‌ی همین تبدیل ساخته شده و بقیه‌ی ستون‌ها را از آن به دست می‌آورد.

### چرا نام ماه‌های شمسی به ترتیب درست نمایش داده نمی‌شوند؟

Power BI متن را بر اساس حروف الفبا مرتب می‌کند. **Sort by column** را طبق بخش [تنظیم جدول در Power BI](#setup) تنظیم کنید.

### اگر پنجشنبه هم تعطیل باشد چه کنم؟

تنظیم را به `WeekendDays = {Day.Thursday, Day.Friday}` تغییر دهید.

### تعطیلات رسمی در جدول هست؟

خیر. بسیاری از تعطیلات رسمی ایران بر اساس تقویم قمری هستند، هر سال جابه‌جا می‌شوند و به‌طور رسمی اعلام می‌شوند. یک جدول کوچک تعطیلات (تاریخ و عنوان) نگه دارید و آن را روی ستون `DateString` با این جدول Merge کنید.

### چرا «امروز» به وقت ایران حساب می‌شود؟

Power BI Service با ساعت UTC کار می‌کند. بدون این تبدیل، `IsToday` و ستون‌های Offset بین ساعت ۰۰:۰۰ تا ۰۳:۳۰ بامداد به وقت تهران هنوز «دیروز» را نشان می‌دهند.

<a name="excel"></a>

### در Excel هم کار می‌کند؟

بله. در Excel از مسیر **Data** ← **Get Data** ← **From Other Sources** ← **Blank Query** وارد شوید، **Advanced Editor** را باز کنید و کد را قرار دهید. نسخه‌ی ۲٫۰ در Excel (Microsoft 365) تست شده است.

<a name="changelog"></a>

## تغییرات نسخه‌ی ۲٫۰

- **۲۱ ستون جدید:** هفته و روز سال، فصل، نیمسال، سال-ماه، تاریخ اول و آخر ماه، تعداد روزهای ماه، سال کبیسه، روز تعطیل و ستون‌های نسبت به امروز.
- **سال‌های کامل شمسی:** به جای تاریخ شروع و پایان میلادی، `FirstPersianYear` و `LastPersianYear` را تعیین کنید.
- **شماره‌ی روز هفته‌ی مطمئن:** نسخه‌ی ۱ نام روزها را با متنی مقایسه می‌کرد که ویندوز با حروف عربی (`ي`، `ك`) برمی‌گرداند. در سیستمی که حروف فارسی برگرداند، `PersianDayNumberofWeek` خالی می‌شد. حالا این ستون مستقیماً از روی تاریخ حساب می‌شود.
- **املای درست فارسی:** نام روزها با حروف فارسی و نیم‌فاصله (`سه‌شنبه`، `پنج‌شنبه`) نوشته می‌شوند تا با متنی که با کیبورد فارسی تایپ می‌شود یکی باشند.
- **نتیجه‌ی یکسان در هر تنظیمات منطقه‌ای:** نام ماه و روز میلادی همیشه انگلیسی است و `EnglishDayNumberofWeek` همیشه از Sunday = 0 شروع می‌شود.
- **سازگار با نسخه‌ی قبل:** نام همه‌ی ستون‌های نسخه‌ی ۱ حفظ شده و می‌توانید کد جدید را جایگزین کوئری قبلی کنید. فقط املای `PersianDayNameOfWeek` و بازه‌ی پیش‌فرض تاریخ تغییر کرده است.
- کد از فایل `Shamsi Calendar.md` به [`ShamsiCalendar.pq`](ShamsiCalendar.pq) منتقل شد.

## ساختار مخزن

<div dir="ltr">

```text
├── ShamsiCalendar.pq   The Power Query (M) script
├── assets/             Banner and social preview image
├── README.md           English README
└── README.fa.md        Persian README (this file)
```

</div>

## پروژه‌های مرتبط

- **[Report Server Monitoring](https://github.com/MostafaTabiefar/Report-Server-Monitoring)**: داشبورد Power BI برای میزان استفاده، دسترسی‌ها و Refreshها در Power BI Report Server
- **[Reporting Service (SSRS) Monitoring](https://github.com/MostafaTabiefar/Reporting-Service-SSRS-Monitoring)**: همین ایده برای SQL Server Reporting Services
- **[DAX Best Practices](https://github.com/MostafaTabiefar/DAX-Best-Practices)**: الگوهای DAX برای Power BI

## مشارکت

ایده، گزارش خطا و پیشنهاد ستون جدید خوشحالمان می‌کند. یک [Issue](https://github.com/MostafaTabiefar/Shamsi-Persian-Calendar-in-Power-Query/issues) باز کنید یا Pull Request بفرستید. اگر این جدول به کارتان آمد، با یک ⭐ کمک کنید دیگران هم پیدایش کنند.

## سازنده

**Mostafa Tabiefar**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Mostafa%20Tabiefar-0A66C2?logo=linkedin&logoColor=white)](https://linkedin.com/in/mostafa-tabiefar)
[![GitHub](https://img.shields.io/badge/GitHub-MostafaTabiefar-181717?logo=github)](https://github.com/MostafaTabiefar)

## مجوز

این پروژه تحت [مجوز MIT](LICENSE) منتشر شده است.

</div>
