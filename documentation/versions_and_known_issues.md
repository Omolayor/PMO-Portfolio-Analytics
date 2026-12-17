# Versions and known issues

## Which file this repository documents

The DAX, Power Query and model documentation were extracted from the local file `PMO Analytics-FP20 Challenge.pbix`, last saved 16 November 2026.

It was matched against the live published report before extraction. 47 visible strings were checked, including page titles, chart titles, subtitles, button labels, table headers and the light-theme toggle:

| Local file | Last saved | Published strings found |
|---|---|---|
| **PMO Analytics-FP20 Challenge.pbix** (documented here) | 16 Nov 2026 | **47 / 47** |
| PMO Analytics-FP20.pbix | 9 Oct 2026 | 46 / 47 (no light-theme toggle) |
| Portfolio Project Management-FP20.pbix | 8 Oct 2026 | 38 / 47 |
| Portfolio Project Management-FP20.building.pbix | 8 Oct 2026 | 38 / 47 |

## Award entry and the published report

* **Award:** submissions closed on 13 October 2026, and the winner was announced on 20 October 2026, according to the official challenge page.
* **Live report:** a "publish to web" link always shows the most recently published version. The live report may therefore include refinements made after judging, for example the light-theme toggle that the 9 October file lacks.
* **Feedback changes:** after review feedback in October 2026, the author applied a set of challenge-feedback changes to the file and kept a backup taken before them.
* **What the documentation describes:** the measures and pages documented here match the current published report.

## Pages

**Published pages.** The report has three pages:
* Portfolio Health
* Delivery Risk
* Value & Decisions

**Hidden helper pages.** These are hidden in view mode and are not documented as separate pages:
* `*_light` copies used by the light theme;
* an SVG hover-suppression page;
* compact hover tooltip pages.

## Not included

* **The `.pbix` file.** It contains the challenge dataset, which is not redistributed (see [`../data/README.md`](../data/README.md)). The report is shared through its published link instead.
* **Local file paths.** They were removed from the Power Query code; the source is written as `File.Contents(SourcePath)`.

## Notes for reviewers

* All numbers describe the **synthetic challenge dataset** as of the default reporting month (September 2026). Changing the reporting month or the slicers changes them.
* The report uses **ZoomCharts Drill Down PRO** custom visuals and an **HTML Content** visual. Viewers need these visuals, which come from AppSource, to edit the file in Power BI Desktop.
