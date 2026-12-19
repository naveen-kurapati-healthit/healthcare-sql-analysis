# Healthcare SQL Analysis

A practice/portfolio SQL project by **Naveen Kurapati** for analyzing healthcare operational data. It demonstrates how SQL can answer common operational questions about patient volume, appointment no-shows, and department performance.

> Note: This is a learning/portfolio project using a sample schema and synthetic-data assumptions. It does not use real patient data and does not represent work for any employer or health system.

## Skills demonstrated

- SQL joins, filtering, grouping, and aggregation
- KPI definitions for healthcare operations
- Date-based trend analysis
- Conditional aggregation with `CASE WHEN`
- Translating operational questions into queries

## Sample schema

| Table | Key columns | Purpose |
|---|---|---|
| `patients` | `patient_id`, `date_of_birth`, `gender`, `zip_code` | Patient demographics (de-identified/sample) |
| `departments` | `department_id`, `department_name` | Clinical/operational departments |
| `providers` | `provider_id`, `provider_name`, `department_id` | Providers and their department |
| `appointments` | `appointment_id`, `patient_id`, `provider_id`, `department_id`, `appointment_date`, `status` | Scheduled visits; `status` is Completed, No-Show, or Cancelled |
| `encounters` | `encounter_id`, `patient_id`, `department_id`, `encounter_date`, `encounter_type` | Completed clinical encounters |

## KPI queries included

See [`queries/kpi_queries.sql`](queries/kpi_queries.sql):

1. **Monthly patient volume** — completed encounters by month and department.
2. **Appointment no-show rate** — no-shows as a percentage of scheduled appointments, by department.
3. **Department performance** — total appointments, completed visits, no-shows, cancellations, and completion rate by department.
4. **Top providers by completed visits** — provider workload ranking.
5. **Repeat-visit patients** — patients with more than one completed encounter in a period.

## How to run

1. Create the sample tables using [`schema/sample_schema.sql`](schema/sample_schema.sql) in PostgreSQL, MySQL, or SQLite (adjust date functions for your dialect if needed).
2. Load your own synthetic/sample data into the tables — never use real patient data in a public project.
3. Run the queries in `queries/kpi_queries.sql` one at a time and compare results by department and month.
4. Optional: export results to Excel or Power BI for charts and dashboards.

## What I practiced

Defining KPIs clearly before writing SQL, handling denominators carefully in rate calculations, and documenting assumptions so results are reproducible.

## Connect

- GitHub: https://github.com/naveen-kurapati-healthit
- LinkedIn: https://www.linkedin.com/in/naveen-kurapati-healthit/
