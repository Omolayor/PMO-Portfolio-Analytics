# Data model and validation

## Star schema

* **Fact table:** `FactProjectMonthly`, one row per project per month (1,696 rows).
* **Dimensions:** nine dimension tables, all joined on surrogate keys with **one-to-many, single-direction** relationships.
* **Employee dimension:** employees are modelled once (`DimEmployee`, hidden). Two role-playing dimensions are built from it in Power Query:
  * `DimProjectManager`, 24 employees;
  * `DimSponsor`, 12 employees.

  Manager and sponsor therefore filter independently of each other.
* **Measure table:** all measures live in a dedicated `Portfolio Measures` table, organised into numbered display folders.

```mermaid
erDiagram
    FactProjectMonthly }o--|| DimDate : "ReportingDateKey"
    FactProjectMonthly }o--|| DimProject : "ProjectKey"
    FactProjectMonthly }o--|| DimProgramme : "ProgrammeKey"
    FactProjectMonthly }o--|| DimBusinessUnit : "BusinessUnitKey"
    FactProjectMonthly }o--|| DimLocation : "LocationKey"
    FactProjectMonthly }o--|| DimDeliveryModel : "DeliveryModelKey"
    FactProjectMonthly }o--|| DimStrategicTheme : "StrategicThemeKey"
    FactProjectMonthly }o--|| DimProjectManager : "ProjectManagerKey"
    FactProjectMonthly }o--|| DimSponsor : "SponsorKey"
```

**Helper tables (DAX):**
* `RAG History Period`: month offsets −9…0, for the RAG history view.
* `Project Table Page`: page numbers for the paginated project tables (9 projects per page).
* Hidden `Overview` and `Validation` sheets from the workbook, kept for reference.

## Data preparation (Power Query)

* **Loading:** every table is loaded from its own worksheet, headers are promoted, and explicit types are applied. A second "Verified Types" step re-asserts the intended schema. See [`../power-query/`](../power-query/).
* **Typing rules:**
  * Int64 for keys, counts and hours;
  * decimal for EUR amounts, rates, scores and coordinates;
  * date for actual dates;
  * text for labels and statuses.
* **One type fix:** `ActualCostToDateEUR` arrived as text and was converted to a whole number.
* **Nothing altered:** no rows were removed, filled, capped, de-duplicated or sign-reversed.
* **Model settings:**
  * implicit summarisation is disabled for snapshot columns;
  * `MonthName` sorts by `MonthNumber`;
  * geographic data categories are set;
  * `DimDate` is marked as the date table.

## Validation performed by the author

Source: the author's working audit notes made while building the model, September 2026.

| Check | Result |
|---|---|
| Grain | 1,696 rows = 1,696 distinct `SnapshotKey`; no duplicate project-month rows |
| Referential integrity | Zero orphan keys for all nine fact foreign keys (including both employee roles); dimension keys unique |
| Relationship behaviour | Every member of each dimension filters exactly the same fact rows as a direct key filter (zero mismatches); all 288 manager × sponsor combinations verified |
| Load fidelity | Model tables compared with the unchanged workbook: zero mismatched cells |
| Business rules | No actual progress outside bounds, no actual cost above forecast, no critical risks above open risks, no milestone-count contradictions |
| Earned-value formulas | Using EV = budget × actual progress, every row reconciles within €0.50: SV = planned cost − EV, CV = EV − actual cost |
| Measure accuracy | 3,684 value and blank checks in 79 filter contexts against an independent workbook calculation: zero mismatches |
| Snapshot logic | Carried-forward month (project 3, July 2025), status transitions, multi-month and disjoint date selections all behave as designed |

**Known data exceptions** were documented and kept, not silently corrected:
* 1,023 blank `BenefitRealisationPct` values, all with a zero denominator;
* 374 baseline and 438 forecast completion dates outside the supplied calendar;
* 106 decreases in realised benefit across 33 projects.

## Core DAX design

1. **As-of snapshot ("latest known") logic.**
   * For the selected reporting month, each project's latest snapshot at or before that month is used.
   * Projects that did not report that month are carried forward and flagged (*carried snapshots*).
   * Projects that had not started are excluded, never zero-filled.
   * Amounts are summed once per project. Health, progress and delay are unweighted project averages.
2. **Matched-cohort comparisons.** Month-over-month changes (health, benefit realisation, cost overrun, progress gap, delay, critical milestones) compare the **same projects** in the current and the immediately preceding reporting month. New entrants therefore do not distort the change.
3. **Three-month deterioration.** This flags projects whose health declined in consecutive months across a three-month window.
4. **Rule-based decision engine.**
   * `Project Decision Recommendation` assigns each project one of **Accelerate, Recover, Pause, Terminate candidate** or **Review**.
   * The inputs are strategic alignment, forecast benefit ÷ budget, health score, capacity coverage, risk exposure, critical risks, overdue critical milestones, overdue mitigations and forecast delay.
   * Every threshold is a named measure in folder `11 Value and Decisions\00 Editable Thresholds`, so the rules are transparent and adjustable. A validity check returns *Review* if the thresholds are inconsistent.
   * Stale evidence (snapshots older than the maximum allowed age) or missing inputs force *Review*.
5. **Presentation measures.** HTML/SVG measures render the KPI cards, status pills, capacity bars and project detail panels. These sit in a separate file, [`../dax/measures_html_svg_visuals.dax`](../dax/measures_html_svg_visuals.dax).
