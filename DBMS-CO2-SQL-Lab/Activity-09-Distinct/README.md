# Activity 09 – Using DISTINCT

## Objective

This practical demonstrates how the SQL `DISTINCT` keyword retrieves unique values from database tables by removing duplicate rows from query results. It is used to identify the different departments, cities, registration statuses, semesters, department-city combinations, and training programmes represented in the database.

## Database

The SQL script selects the `StudentManagement` database:

```sql
USE StudentManagement;
```

The queries use the `students`, `Registrations`, and `TrainingPrograms` tables.

## Queries performed

### Q1. Display the different departments represented in the Students table

```sql
SELECT DISTINCT Department
FROM students;
```

This query returns each department only once, even when multiple students belong to the same department.

**Screenshot 1 – Distinct departments**

<p align="center">
  <img src="screenshots/01-distinct-departments.webp" width="700" alt="Result showing the distinct departments">
</p>

The result contains Computer Science, Commerce, and Mathematics.

### Q2. Display the different cities from which students come

```sql
SELECT DISTINCT City
FROM students;
```

This query retrieves the unique city names from the `students` table. Repeated city values are displayed only once.

**Screenshot 2 – Distinct cities**

<p align="center">
  <img src="screenshots/02-distinct-cities.webp" width="700" alt="Result showing the distinct cities">
</p>

### Q3. Display the different registration statuses

```sql
SELECT DISTINCT Status
FROM Registrations;
```

This query returns the unique registration statuses stored in the `Registrations` table. In the supplied result, the statuses are `Completed` and `Registered`.

**Screenshot 3 – Distinct registration statuses**

<p align="center">
  <img src="screenshots/03-distinct-registration-statuses.webp" width="700" alt="Result showing the distinct registration statuses">
</p>

### Q4. Display the different semesters represented in the Students table

```sql
SELECT DISTINCT Semester
FROM students;
```

This query displays each semester value only once, regardless of how many students are enrolled in that semester.

**Screenshot 4 – Distinct semesters**

<p align="center">
  <img src="screenshots/04-distinct-semesters.webp" width="700" alt="Result showing the distinct semesters">
</p>

The supplied result contains semesters 1, 2, 3, and 4.

### Q5. Display the unique combinations of Department and City

```sql
SELECT DISTINCT Department, City
FROM students;
```

When `DISTINCT` is applied to multiple columns, MySQL checks the combination of values across all selected columns. A department-city pair appears only once, while the same department or city can still appear in other combinations.

**Screenshot 5 – Distinct Department and City combinations**

<p align="center">
  <img src="screenshots/05-distinct-department-city-combinations.webp" width="700" alt="Result showing unique department and city combinations">
</p>

### Q6. Display the different training programmes for which students have registered

```sql
SELECT DISTINCT
    t.ProgramID,
    t.ProgramName
FROM TrainingPrograms t
INNER JOIN Registrations r
    ON t.ProgramID = r.ProgramID;
```

This query joins `TrainingPrograms` with `Registrations` using the common `ProgramID`.

- `INNER JOIN` matches each registration with its training programme.
- `DISTINCT` ensures that a programme registered by multiple students appears only once.
- The result includes only programmes that have at least one matching registration.

**Screenshot 6 – Distinct registered training programmes**

<p align="center">
  <img src="screenshots/06-distinct-registered-programmes.webp" width="700" alt="Result showing distinct training programmes with registrations">
</p>

## SQL concepts learned

| SQL concept | Purpose |
|---|---|
| `DISTINCT` | Removes duplicate rows from the query result. |
| `SELECT` | Retrieves data from a table. |
| `FROM` | Specifies the source table. |
| Multiple-column `DISTINCT` | Returns unique combinations of selected column values. |
| `INNER JOIN` | Combines matching records from related tables. |
| Table aliases | Uses short names such as `t` and `r` to refer to tables. |

## Important observation

`DISTINCT` does not delete or modify duplicate records stored in the database. It only removes duplicate rows from the result returned by the query. When multiple columns are selected, uniqueness is determined by the complete combination of those column values.

## Summary

In this activity, six SQL queries were executed using `DISTINCT`. The queries identified unique departments, cities, registration statuses, semesters, department-city combinations, and training programmes with registrations.

---

**Practical:** MCA MySQL Practical  
**Activity:** 09 – Using DISTINCT  
**SQL file:** `Activity-09-Distinct.sql`
