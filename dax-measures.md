# DAX Measures

```dax
Total Encounters = COUNTROWS(diabetic_data)
Distinct Patients = DISTINCTCOUNT(diabetic_data[patient_nbr])
Readmitted 30 Count = SUM(diabetic_data[readmitted_30_flag])
Readmission Rate % = DIVIDE([Readmitted 30 Count], [Total Encounters])
Avg Time in Hospital = AVERAGE(diabetic_data[time_in_hospital])
Avg Medications = AVERAGE(diabetic_data[num_medications])
Emergency Encounters = CALCULATE([Total Encounters], diabetic_data[admission_type] = "Emergency")
% of Total Encounters = DIVIDE([Total Encounters], CALCULATE([Total Encounters], ALL(diabetic_data)))
```

Written 24 Dec 2026; understanding being consolidated.
