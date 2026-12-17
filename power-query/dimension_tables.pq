// Dimension tables. Each loads one sheet, promotes headers and applies explicit types twice
// ('Changed Type' then a 'Verified Types' step that re-asserts the intended schema).
// SourcePath: local path to 'PMO Portfolio_From Strategy to Success_C41.xlsx' (FP20 Analytics Challenge 41 dataset; not redistributed)

// ---------------- DimProject ----------------
let
    Source = Excel.Workbook(File.Contents(SourcePath), null, true),
    DimProject_Sheet = Source{[Item="DimProject",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(DimProject_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"ProjectKey", Int64.Type}, {"ProjectID", type text}, {"ProjectName", type text}, {"StartDate", type date}, {"BaselineCompletionDate", type date}, {"PlannedDurationMonths", Int64.Type}, {"Priority", type text}, {"Complexity", type text}, {"StrategicAlignmentScore", type number}, {"ScenarioArchetype", type text}}),
    #"Verified Types" = Table.TransformColumnTypes(#"Changed Type", {{"ProjectKey", Int64.Type}, {"ProjectID", type text}, {"ProjectName", type text}, {"StartDate", type date}, {"BaselineCompletionDate", type date}, {"PlannedDurationMonths", Int64.Type}, {"Priority", type text}, {"Complexity", type text}, {"StrategicAlignmentScore", type number}, {"ScenarioArchetype", type text}})
in
    #"Verified Types"

// ---------------- DimProgramme ----------------
let
    Source = Excel.Workbook(File.Contents(SourcePath), null, true),
    DimProgramme_Sheet = Source{[Item="DimProgramme",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(DimProgramme_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"ProgrammeKey", Int64.Type}, {"PortfolioCategory", type text}, {"LeadBusinessUnitKey", Int64.Type}}),
    #"Verified Types" = Table.TransformColumnTypes(#"Changed Type", {{"ProgrammeKey", Int64.Type}, {"ProgrammeName", type text}, {"PortfolioCategory", type text}, {"LeadBusinessUnitKey", Int64.Type}})
in
    #"Verified Types"

// ---------------- DimBusinessUnit ----------------
let
    Source = Excel.Workbook(File.Contents(SourcePath), null, true),
    DimBusinessUnit_Sheet = Source{[Item="DimBusinessUnit",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(DimBusinessUnit_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"BusinessUnitKey", Int64.Type}, {"BusinessUnitName", type text}, {"Division", type text}, {"PrimaryValueDriver", type text}}),
    #"Verified Types" = Table.TransformColumnTypes(#"Changed Type", {{"BusinessUnitKey", Int64.Type}, {"BusinessUnitName", type text}, {"Division", type text}, {"PrimaryValueDriver", type text}})
in
    #"Verified Types"

// ---------------- DimDeliveryModel ----------------
let
    Source = Excel.Workbook(File.Contents(SourcePath), null, true),
    DimDeliveryModel_Sheet = Source{[Item="DimDeliveryModel",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(DimDeliveryModel_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"DeliveryModelKey", Int64.Type}, {"GovernanceApproach", type text}, {"DeliveryModel", type text}}),
    #"Verified Types" = Table.TransformColumnTypes(#"Changed Type", {{"DeliveryModelKey", Int64.Type}, {"DeliveryModel", type text}, {"GovernanceApproach", type text}})
in
    #"Verified Types"

// ---------------- DimStrategicTheme ----------------
let
    Source = Excel.Workbook(File.Contents(SourcePath), null, true),
    DimStrategicTheme_Sheet = Source{[Item="DimStrategicTheme",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(DimStrategicTheme_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"StrategicThemeKey", Int64.Type}, {"StrategicTheme", type text}}),
    #"Verified Types" = Table.TransformColumnTypes(#"Changed Type", {{"StrategicThemeKey", Int64.Type}, {"StrategicTheme", type text}})
in
    #"Verified Types"

// ---------------- DimLocation ----------------
let
    Source = Excel.Workbook(File.Contents(SourcePath), null, true),
    DimLocation_Sheet = Source{[Item="DimLocation",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(DimLocation_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"LocationKey", Int64.Type}, {"City", type text}, {"Country", type text}, {"Region", type text}, {"Latitude", type number}, {"Longitude", type number}}),
    #"Verified Types" = Table.TransformColumnTypes(#"Changed Type", {{"LocationKey", Int64.Type}, {"City", type text}, {"Country", type text}, {"Region", type text}, {"Latitude", type number}, {"Longitude", type number}})
in
    #"Verified Types"

// ---------------- DimDate ----------------
let
    Source = Excel.Workbook(File.Contents(SourcePath), null, true),
    DimDate_Sheet = Source{[Item="DimDate",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(DimDate_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"DateKey", Int64.Type}, {"Date", type date}, {"Year", Int64.Type}, {"MonthNumber", Int64.Type}, {"MonthName", type text}, {"Quarter", type text}, {"FiscalYear", Int64.Type}, {"FiscalYearLabel", type text}, {"IsWeekend", Int64.Type}}),
    #"Verified Types" = Table.TransformColumnTypes(#"Changed Type", {{"DateKey", Int64.Type}, {"Date", type date}, {"Year", Int64.Type}, {"MonthNumber", Int64.Type}, {"MonthName", type text}, {"Quarter", type text}, {"FiscalYear", Int64.Type}, {"FiscalYearLabel", type text}, {"IsWeekend", Int64.Type}})
in
    #"Verified Types"

// ---------------- DimEmployee ----------------
let
    Source = Excel.Workbook(File.Contents(SourcePath), null, true),
    DimEmployee_Sheet = Source{[Item="DimEmployee",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(DimEmployee_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"EmployeeKey", Int64.Type}, {"EmployeeName", type text}, {"PortfolioRole", type text}, {"Seniority", type text}, {"HomeBusinessUnitKey", Int64.Type}}),
    #"Verified Types" = Table.TransformColumnTypes(#"Changed Type", {{"EmployeeKey", Int64.Type}, {"EmployeeName", type text}, {"PortfolioRole", type text}, {"Seniority", type text}, {"HomeBusinessUnitKey", Int64.Type}})
in
    #"Verified Types"

// ---------------- DimProjectManager ----------------
let
    Source = DimEmployee,
    RoleRows = Table.SelectRows(Source, each [PortfolioRole] = "Project Manager")
in
    RoleRows

// ---------------- DimSponsor ----------------
let
    Source = DimEmployee,
    RoleRows = Table.SelectRows(Source, each [PortfolioRole] = "Executive Sponsor")
in
    RoleRows
