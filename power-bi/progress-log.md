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
