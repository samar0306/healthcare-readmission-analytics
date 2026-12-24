# Healthcare Readmission Analytics

SQL + Power BI analysis of the Diabetes 130-US Hospitals dataset (101,766 encounters, 1999-2008) to identify 30-day readmission drivers.

## Business questions

- What is the 30-day readmission rate by age group and diagnosis?
- How do length of stay and prior visits relate to readmission?
- Which admission sources and medication patterns carry higher risk?

## Planned structure

- `sql/` — cohort definition, cleaning, analysis
- `powerbi/` — dashboard + screenshots
- `insights.md` — findings and recommendations

## Status

In progress.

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


## Checklist

- [x] Power Query cleaning basics
- [x] Merge queries
- [x] Unpivot
- [x] Star schema modelling
- [x] First DAX measures
- [ ] Dashboard pages
- [x] Screenshots
- [ ] Insights/recommendations
- [ ] SQL analysis
