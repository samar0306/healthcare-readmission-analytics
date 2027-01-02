## Progress log

### 24 Dec 2026 — Power Query cleaning, modelling, first DAX measures

- Profiled full dataset (101,766 encounters) in Power Query: column quality/distribution on entire dataset
- Duplicate check on encounter_id; patient_nbr repeats kept as real repeat visits
- Replaced "?" missing values with null across all columns; dropped weight column (~97% empty)
- Fixed data types; cleaned age ranges into age_group_clean; conditional columns readmitted_30_flag, readmitted_any_flag; custom columns total_prior_visits, meds_per_day, age_midpoint
- Split IDS_mapping into admission_type / discharge / admission_source tables; Merge Queries (left join) to add descriptions; row count verified unchanged at 101,766
- Unpivoted medication columns to long format (medications_unpivoted), filtered out "No" status
- Star schema model: diabetic_data fact table with dimension tables, one-to-many, single cross-filter, foreign keys hidden
- First DAX measures written (see dax-measures.md)

![Star schema model view](screenshots/model-view-star-schema.png)

![Power Query Applied Steps](screenshots/power-query-applied-steps.png)

### 2027-01-01 — Dashboard Page 1 complete

- Dashboard Page 1 complete. Screenshot: `screenshots/healthcare-page1-2027-01-01.png`
- KPI cards (filtered Page 1 view — not full dataset totals; the full dataset is 101,766 encounters): Encounters 99,343; Readmissions 11,314; Readmission Rate 11.39%; Unique Patients 69,990. The discharge table shows Filter (2), confirming this is a filtered view.
- Headline insight: "3+ prior inpatient visits: 6.9% of encounters, 15.9% of readmissions"
- Share of encounters vs share of readmissions by prior inpatient visits (0 / 1 / 2 / 3+)
- Readmission rate by prior inpatient visits (combo chart): 8.59% at 0 prior inpatient visits rising to 26.40% at 3+, with a baseline rate line
- Discharge group table ranked by readmission rate, with Rate Lift and Risk Label: rehab facility highest at 27.70% (Rate Lift 2.43, Risk Label: High); discharged to home 9.30% (Rate Lift 0.82, Risk Label: Baseline or below)
- Next step: learn the Page 1 measures (Rate Lift, Risk Label, share measures) and explain them.

![Dashboard Page 1](screenshots/healthcare-page1-2027-01-01.png)

### 2027-01-02 — Dashboard Page 2 complete (review-rule trade-off)

- Dashboard Page 2 complete. Screenshot: `screenshots/healthcare-page2-2027-01-02.png`
- Title: "Stricter rules raise hit rate but catch fewer readmissions"
- Slicers: Min Inpatient slicer (1-5, 3 selected) + Min Emergency slider
- KPI cards at 3+ (Page 2 rule view): Flagged Cases 6,814, Workload 6.86%, Hit Rate 26.40%, Capture Rate 15.90%, Missed Readmissions 9,515, Rule Lift 2.32, False Alerts 5,015, Reviews per Catch 3.79
- Five review rules compared table: A 1+IP (33.32% workload, 16.99% hit, 49.71% capture); B 2+IP (14.21% workload, 22.02% hit, 27.47% capture); C 3+IP (6.86% workload, 26.40% hit, 15.90% capture); D 3+IP or 2+ER (9.29% workload, 23.55% hit, 19.21% capture); E 2+IP or 2+ER (16.09% workload, 21.17% hit, 29.90% capture)
- Trade-off line chart as inpatient threshold rises
- Scatter review effort vs readmissions caught
- Matrix readmission rate by discharge and prior visits (home 6.62% at 0 to 26.40% at 3+)
- Teach-back: "In one line: at 3+ inpatient visits you review only 6.9% of cases and 26.40% of them are readmitted, but you catch just 15.9% of all readmissions. For the interview: there's no single "best" rule. It depends on how many cases the team can handle, and these rules still need testing on new data. In financial crime work, the similar question is which alert threshold to set."

![Dashboard Page 2](screenshots/healthcare-page2-2027-01-02.png)


### 2027-01-02 — Dashboard Page 3 complete (case review queue)

- Dashboard Page 3 complete (case review queue). Screenshot: `screenshots/healthcare-page3-2027-01-02.png`
- Navigation: Risk Overview / Review Rules / Case Review
- KPI cards: Encounters 9,228; Distinct Patients 4,987 flagged for case review (3+ prior inpatient visits or 2+ emergency visits)
- Readmission Rate by Review Tier: Both 34.16%, Inpatient only 24.73%, Emergency only 15.49%, compared with a baseline of 11.39%
- Risk grid: prior inpatient visits vs prior emergency visits
- Flagged encounters by discharge disposition — mostly discharged home
- Repeat patients: 297 patients with 5+ stays, accounting for 2,314 stays
- Decomposition tree by review tier and age group
- Still pending: case list / drill-through
- Teach-back: the three pages answer, in order, where the risk is -> which rule flags it -> which cases to review. Interview line: "I'd review cases with both signals first, and look at repeat patients as a whole rather than stay by stay."
- Upfront note: this is healthcare, not fraud, and the review rule is still untested on new cases.

![Dashboard Page 3](screenshots/healthcare-page3-2027-01-02.png)
