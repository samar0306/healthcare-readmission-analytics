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
