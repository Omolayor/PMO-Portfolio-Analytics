# Dashboard

**Live report (Power BI, publish to web):**
https://app.powerbi.com/view?r=eyJrIjoiMGM1MGI3YWMtZmFiZi00NWU4LTljN2QtOGI0ZmQ0MzgzYTg3IiwidCI6IjQ2NTRiNmYxLTBlNDctNDU3OS1hOGExLTAyZmU5ZDk0M2M3YiIsImMiOjl9

The `.pbix` file is not included because it embeds the challenge dataset, which is not redistributed. Everything needed to understand how the report is built is in this repository:

| Folder | Contents |
|---|---|
| [`../dax/`](../dax/) | Analytical measures, HTML/SVG presentation measures and calculated tables |
| [`../power-query/`](../power-query/) | M code for every loaded table |
| [`../documentation/`](../documentation/) | Data dictionary, data model, validation, versions |
| [`../screenshots/`](../screenshots/) | The three report pages |

## Report features

* **Navigation and guidance:** buttons for the three pages, a Guide overlay and Reset.
* **Themes:** light and dark themes, switched with bookmarks.
* **Bookmark-driven switch buttons:** let one chart area change view, for example Milestones / Method / Priority / Theme / Category on Delivery Risk.
* **Drill-down:** ZoomCharts Drill Down PRO charts drill from programme or business unit down to delivery model, complexity, priority or month.
* **HTML/SVG KPI cards:** each card has a ring gauge, a reference bar and a context line.
* **Paginated project tables:** 9 projects per page, with status pills, heat-shaded cells and inline capacity bars.
* **Manager performance view and project decision desk:** reached from the Delivery Risk and Value & Decisions tables.
