# Data dictionary

**Source:** `PMO Portfolio_From Strategy to Success_C41.xlsx`, the FP20 Analytics Challenge 41 dataset. It is not redistributed here; see [`../data/README.md`](../data/README.md).

**Scope:**
* 100 projects, 1,696 monthly project snapshots, reporting months October 2023 – September 2026.
* 10 programmes, 8 business units, 8 locations, 3 delivery models and 8 strategic themes.
* 36 employees: 24 project managers and 12 sponsors.

Types are the model's data types after Power Query typing. Descriptions are written for this repository from the dataset's own definitions and the author's model notes.

## FactProjectMonthly (one row per project per reporting month)

**How to aggregate.** Budgets, forecasts, cumulative costs, progress and benefits-to-date are **snapshot (semi-additive) values**. They are read at the selected reporting month, never summed over time.

| Group | Columns | Type | Meaning |
|---|---|---|---|
| Keys | SnapshotKey, ReportingDateKey, ProjectKey, ProgrammeKey, BusinessUnitKey, ProjectManagerKey, SponsorKey, LocationKey, DeliveryModelKey, StrategicThemeKey | Whole number | Snapshot ID, month-end date key (YYYYMMDD) and foreign keys to each dimension |
| Status | ProjectStatus, LifecycleStage, RAGStatus | Text | Status, lifecycle stage and Red/Amber/Green delivery band at that month (they change over time, so they live in the fact table) |
| Progress | PlannedProgressPct, ActualProgressPct | Decimal | Baseline expected vs reported completion |
| Cost | BaselineBudgetEUR, PlannedCostToDateEUR, ActualCostToDateEUR, ForecastTotalCostEUR | Decimal | Approved budget, planned and actual cumulative cost, estimate at completion |
| Earned value | ScheduleVarianceEUR, CostVarianceEUR, SchedulePerformanceIndex, CostPerformanceIndex | Decimal | Earned-value variances and the SPI and CPI indices |
| Schedule | BaselineCompletionDateKey, ForecastCompletionDateKey, ForecastDelayDays | Whole number | Planned and forecast completion, forecast delay in days |
| Milestones | TotalMilestones, MilestonesDue, MilestonesCompletedOnTime, OverdueMilestones, CriticalMilestonesOverdue | Whole number | Milestone counts at the snapshot |
| Resources | PlannedResourceHours, AvailableResourceHours, ActualResourceHours, ResourceCapacityGapHours | Whole number | Capacity plan; gap = available − planned hours |
| Risk | OpenRisks, CriticalRisks, RiskExposureScore, OverdueMitigationActions | Whole number / Decimal | Open and critical risks, weighted exposure score, overdue mitigations |
| Benefits | PlannedBenefitEUR, PlannedBenefitToDateEUR, ForecastBenefitEUR, RealisedBenefitToDateEUR, BenefitRealisationPct | Decimal | Lifetime and to-date planned benefit, forecast lifetime benefit, realised benefit, realisation % |
| Change and quality | ApprovedScopeChanges, ApprovedChangeValueEUR, OpenQualityDefects, StakeholderConfidenceScore | Whole number / Decimal | Scope changes, change value, open defects, stakeholder confidence |
| Health | PortfolioHealthScore | Decimal | Composite 0–100 delivery-health indicator |

## Dimensions

| Table | Grain | Key used by the fact table | Notes |
|---|---|---|---|
| DimProject | One project (100) | ProjectKey | ProjectID, ProjectName, StartDate, BaselineCompletionDate, PlannedDurationMonths, Priority, Complexity, StrategicAlignmentScore, ScenarioArchetype |
| DimProgramme | One programme (10) | ProgrammeKey | |
| DimBusinessUnit | One business unit (8) | BusinessUnitKey | |
| DimDeliveryModel | One delivery model (3) | DeliveryModelKey | |
| DimStrategicTheme | One strategic theme (8) | StrategicThemeKey | |
| DimLocation | One location (8) | LocationKey | City, country, latitude and longitude (geographic data categories set) |
| DimDate | One calendar day (1,096) | DateKey → ReportingDateKey | Marked as the date table; fiscal year runs April–March |
| DimEmployee | One employee (36) | (hidden source) | Shared source for the two role-playing dimensions below |
| DimProjectManager | One project manager (24) | EmployeeKey → ProjectManagerKey | Power Query reference of DimEmployee filtered to PortfolioRole = "Project Manager" |
| DimSponsor | One sponsor (12) | EmployeeKey → SponsorKey | Power Query reference of DimEmployee filtered to PortfolioRole = "Executive Sponsor" |
