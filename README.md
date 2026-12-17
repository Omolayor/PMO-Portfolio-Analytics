# PMO Portfolio Analytics: From Strategy to Success

### 🏆 First Place: FP20 Analytics × ZoomCharts Data Challenge #41 (October 2026)

![Power BI](https://img.shields.io/badge/Power%20BI-Desktop-F2C811?logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-126%20measures%20documented-0E7C7B)
![Power Query](https://img.shields.io/badge/Power%20Query-M-1F4E79)
![Award](https://img.shields.io/badge/Award-1st%20Place-C0392B)

**[▶ View the interactive Power BI dashboard](https://app.powerbi.com/view?r=eyJrIjoiMGM1MGI3YWMtZmFiZi00NWU4LTljN2QtOGI0ZmQ0MzgzYTg3IiwidCI6IjQ2NTRiNmYxLTBlNDctNDU3OS1hOGExLTAyZmU5ZDk0M2M3YiIsImMiOjl9)** · **[🏆 Official challenge page](https://zoomcharts.com/en/microsoft-power-bi-custom-visuals/challenges/fp20-analytics-challenge-41)** · **[💼 LinkedIn](https://www.linkedin.com/in/akindele-omolayo-ab638222b)**

A three-page Power BI report for a Project Management Office (PMO) that oversees 100 projects. It answers three leadership questions in turn:

* **Portfolio Health:** is the portfolio healthy and funded?
* **Delivery Risk:** where is delivery slipping?
* **Value & Decisions:** which projects should leadership accelerate, recover, pause or review?

The model is built on monthly project snapshots. Its "latest known snapshot" logic keeps projects that did not report in a given month in view, instead of silently dropping them.

![Portfolio Health page](screenshots/01_portfolio_health.png)

---

## Contents

[Award](#award-and-recognition) · [Business problem](#business-problem) · [Dataset](#dataset) · [Data preparation and validation](#data-preparation-and-validation) · [Data model](#data-model) · [Analytical methodology](#analytical-methodology) · [Dashboard pages](#dashboard-pages) · [Key findings](#key-findings) · [Tools](#tools-and-technologies) · [Repository structure](#repository-structure) · [Versions](#versions-and-known-issues) · [Author](#author)

---

## Award and recognition

<img src="screenshots/award_certificate_challenge41.png" alt="Certificate of Achievement: 1st place, FP20 Analytics and ZoomCharts Challenge 41, October 2026" width="480" align="right">

* **Result:** **1st place (Winner)**, FP20 Analytics × ZoomCharts Data Challenge #41, *PMO Portfolio: From Strategy to Success*.
* **Official entry title:** *Power BI Project Portfolio Budget and Benefits Dashboard*, author Akindele Omolayo.
* **Challenge window:** 17 September – 20 October 2026. Submissions closed on 13 October, and the winner was announced on **20 October 2026**.
* **Organisers:** [ZoomCharts](https://www.zoomcharts.com) in partnership with FP20 Analytics.

**Evidence:**
* The [official challenge page](https://zoomcharts.com/en/microsoft-power-bi-custom-visuals/challenges/fp20-analytics-challenge-41) names this report as *Winner of the challenge*.
* The certificate (right) reads: *"In recognition of being awarded 1st place in the FP20 Analytics and ZoomCharts Challenge 41"* (October 2026).

<br clear="right">

---

## Business problem

A PMO receives monthly status snapshots for every project. Not every project reports every month, and each snapshot carries dozens of financial, schedule, resource, risk and benefit measures. Leadership needs to know three things:

1. **Health and funding.** How healthy is the portfolio, and is spending tracking the approved budget?
2. **Delivery risk.** Where do delay, overdue critical milestones, capacity shortfalls and open risks concentrate?
3. **Value and action.** Is the portfolio still worth its cost, and what should happen to each project?

Each page answers one of these questions. Every visual carries its own question as a subtitle, for example *"Where do overruns concentrate?"*.

## Dataset

The data is the challenge dataset *PMO Portfolio: From Strategy to Success*, supplied as an Excel workbook. It is **synthetic** and is **not redistributed here** (see [`data/README.md`](data/README.md)).

| Item | Value |
|---|---|
| Projects | 100 |
| Monthly snapshots (fact rows) | 1,696 |
| Reporting period | October 2023 – September 2026 |
| Programmes / business units / locations | 10 / 8 / 8 |
| Delivery models / strategic themes | 3 / 8 |
| Employees | 36 (24 project managers, 12 executive sponsors) |
| Fact columns | 49 (budget, cost, earned-value, progress, milestones, resources, risks, benefits, health) |

Full column definitions: [`documentation/data_dictionary.md`](documentation/data_dictionary.md).

## Data preparation and validation

* **Power Query.** Each worksheet is loaded with explicit, re-verified data types; see [`power-query/`](power-query/).
  * One source field (`ActualCostToDateEUR`) was converted from text to a whole number.
  * Nothing else was altered: no rows were removed, imputed or capped.
* **Role-playing employee dimensions.** `DimProjectManager` and `DimSponsor` are built from one employee table, so manager and sponsor filter independently.
* **Validation.** The author checked the model against the source workbook. Highlights:
  * **Grain:** 1,696 rows = 1,696 unique snapshots.
  * **Keys:** zero orphan keys across all nine foreign keys.
  * **Load fidelity:** zero mismatched cells against the workbook.
  * **Earned value:** formulas reconcile within €0.50.
  * **Measures:** 3,684 measure checks in 79 filter contexts match an independent workbook calculation with zero mismatches.
* **Documented exceptions.** These were kept rather than "fixed": blank benefit-realisation rates with zero denominators, and completion dates outside the supplied calendar.

Details: [`documentation/data_model_and_validation.md`](documentation/data_model_and_validation.md).

## Data model

A star schema joins one monthly fact table to nine dimensions, all one-to-many and single-direction. A dedicated measure table holds the measures in numbered display folders.

```mermaid
erDiagram
    FactProjectMonthly }o--|| DimDate : ReportingDateKey
    FactProjectMonthly }o--|| DimProject : ProjectKey
    FactProjectMonthly }o--|| DimProgramme : ProgrammeKey
    FactProjectMonthly }o--|| DimBusinessUnit : BusinessUnitKey
    FactProjectMonthly }o--|| DimLocation : LocationKey
    FactProjectMonthly }o--|| DimDeliveryModel : DeliveryModelKey
    FactProjectMonthly }o--|| DimStrategicTheme : StrategicThemeKey
    FactProjectMonthly }o--|| DimProjectManager : ProjectManagerKey
    FactProjectMonthly }o--|| DimSponsor : SponsorKey
```

## Analytical methodology

The DAX is in [`dax/`](dax/). It holds:
* **114 analytical measures**: the measures used on the three pages, plus every measure they depend on;
* **12 HTML/SVG presentation measures**;
* **3 calculated tables**.

| Technique | What it does |
|---|---|
| **As-of ("latest known") snapshots** | For the selected reporting month, each started project contributes its most recent snapshot on or before that month. Non-reporters are carried forward and flagged (*"39 reported · 61 carried snapshots"*). Amounts are counted once per project. |
| **Matched-cohort comparisons** | Month-over-month changes compare the *same* projects in both months, so new or missing projects do not distort the trend. |
| **Three-month deterioration** | Flags projects whose health declined repeatedly within three months (*"4 projects declined twice in 3 months"*). |
| **Rule-based decision engine** | `Project Decision Recommendation` labels each project **Accelerate, Recover, Pause, Terminate candidate** or **Review**, based on alignment, benefit/budget, health, capacity, risk, milestones, mitigations and delay. Every threshold is an editable named measure. Stale or missing evidence, or inconsistent thresholds, force **Review**. |
| **Earned-value metrics** | Schedule and cost variance, cost overrun and progress gap, with the source sign conventions verified. |
| **HTML/SVG measures** | Render KPI cards with ring gauges, status pills, capacity bars and the leadership action queue. |

## Dashboard pages

### 1. Portfolio Health: *Is the portfolio healthy and funded?*
![Portfolio Health](screenshots/01_portfolio_health.png)

* **KPI cards:** projects in view, portfolio health, projects needing attention, forecast budget overrun, benefits realised to plan.
* **Tabs:**
  * **Funding:** budget vs forecast vs actual cost over time.
  * **Health & benefits.**
  * **What changed?** Matched-cohort changes.
* **Charts:**
  * RAG status by business unit, drilling down to programme.
  * Forecast cost overrun by programme.
  * Realised vs planned benefits by theme.
  * Portfolio budget by location (map).

### 2. Delivery Risk: *Where is delivery slipping?*
![Delivery Risk](screenshots/02_delivery_risk.png)

* **KPI cards:** delayed projects, overdue critical milestones, capacity shortfall (hours), overdue mitigation actions, critical open risks.
* **Charts:**
  * Capacity gap vs forecast delay (scatter).
  * Risk exposure by project.
  * Overdue milestones by programme and severity.
* **Delivery exceptions table:** a paginated, searchable table with a link to the manager performance view.

### 3. Value & Decisions: *What should leadership do?*
![Value & Decisions](screenshots/03_value_and_decisions.png)

* **KPI cards:** forecast lifetime benefit, benefit/budget ratio, benefit gap to plan, intervention candidates, snapshots needing refresh.
* **Charts:**
  * Review-action budget by programme.
  * Forecast benefit revisions.
  * Benefit shortfall by programme and delivery health.
* **Decision review table and leadership action queue.** Selecting a project opens its decision desk.

## Key findings

*All figures describe the synthetic challenge dataset at the default reporting month (September 2026), as shown in the published report.*

**Health and funding**
* **Coverage:** all **100 projects** are in view, but only **39** reported in September; **61** are carried-forward snapshots.
  * As a result, **61 snapshots need fresh evidence** before decisions are taken on them.
* **Health:** average portfolio health is **85.1 / 100**.
  * **14 projects** are amber (none red).
  * **4 projects** declined twice in three months.
* **Cost:** forecast cost exceeds the approved budget (€86.38m) by **€11.93m (13.8%)**.
* **Benefits:** realised benefits stand at **71.7%** of planned-to-date, **€33.69m** below plan.

**Delivery risk**
* **Delay:** **48 projects** are delayed, holding **€40.22m** of budget.
* **Milestones:** **55 critical milestones** are overdue, across 32 projects; there are 125 overdue milestones in total.
* **Capacity:** the capacity shortfall is **14,946 hours**, with 31 of 39 reporting projects in deficit.
* **Risks and mitigations:**
  * **107** mitigation actions are overdue, across 65 projects.
  * **54** open risks are critical (13.6% of 397).

**Value and decisions**
* **Benefit:** forecast lifetime benefit is **€149.01m**, which is €14.79m below baseline.
  * That equals **1.73×** expected benefit per €1 budgeted, a gross figure before costs and not a return on investment.
* **Intervention candidates:** **35 projects** are flagged for leadership review: 31 recover and 4 pause.
* **Largest benefit gap:** PRJ-0006 *Finance Migration 006*, at **€2.15m**.

## Tools and technologies

* **Power BI Desktop:** star-schema modelling, DAX, Power Query (M), bookmarks, tooltip pages, light and dark themes.
* **Custom visuals:**
  * ZoomCharts Drill Down PRO, for the drill-down charts and the map;
  * an HTML Content visual, which renders the HTML/SVG measures.
* **Excel:** the source workbook and the independent validation calculations.

## Repository structure

```
PMO-Portfolio-Analytics/
├── README.md
├── dashboard/README.md            # live report link and report features
├── data/README.md                 # dataset source; data not redistributed
├── dax/
│   ├── measures_analytical.dax    # 114 measures, grouped by display folder
│   ├── measures_html_svg_visuals.dax  # 12 HTML/SVG presentation measures
│   └── calculated_tables.dax
├── power-query/
│   ├── FactProjectMonthly.pq
│   └── dimension_tables.pq
├── documentation/
│   ├── data_dictionary.md
│   ├── data_model_and_validation.md
│   └── versions_and_known_issues.md
└── screenshots/                   # report pages and award certificate
```

## Versions and known issues

* **Source file:** the documented file is the local `PMO Analytics-FP20 Challenge.pbix`, last saved 16 Nov 2026. It matched all 47 visible strings checked in the live published report.
* **Live report vs entry:** a publish-to-web link shows the latest published version, so it may include refinements made after judging.
* **Not included:** the `.pbix` file and the dataset. The hidden helper pages (light-theme copies and tooltip pages) are not documented as separate pages.

See [`documentation/versions_and_known_issues.md`](documentation/versions_and_known_issues.md).

## Author

**Akindele Omolayo**
* [LinkedIn](https://www.linkedin.com/in/akindele-omolayo-ab638222b)
* [GitHub](https://github.com/Omolayor)

*No licence has been added to this repository yet. All rights are reserved by the author.*
