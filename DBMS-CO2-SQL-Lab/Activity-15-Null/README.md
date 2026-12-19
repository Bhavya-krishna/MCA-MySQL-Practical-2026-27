# Activity 15 – Using IS NULL and IS NOT NULL

## Objective

This practical demonstrates how to identify missing and available values in a database using the SQL `IS NULL` and `IS NOT NULL` operators. It checks optional student city information, registration scores, and student CGPA values.

## Database

The SQL script selects the `StudentManagement` database:

```sql
USE StudentManagement;
```

## Preparing a NULL value

The `students` table initially contains city values for all supplied student records. To demonstrate `IS NULL`, the SQL script temporarily sets the city of the student with `StudentID = 1` to `NULL`.

```sql
UPDATE students
SET City = NULL
WHERE StudentID = 1;
```

This makes the city information for Arun Kumar unavailable for the first query. The script restores the original city after the checks:

```sql
UPDATE students
SET City = 'Kochi'
WHERE StudentID = 1;
```

**Note:** The update is a data modification. Run the restoration statement after the practical if you want the original student data preserved.

## Queries performed

### Q1. Display students whose City is NULL

```sql
SELECT *
FROM students
WHERE City IS NULL;
```

This query retrieves student records where the `City` column contains a NULL value.

**Screenshot 1 – Students whose City is NULL**

<p align="center">
  <img src="screenshots/01-students-city-is-null.webp" width="800" alt="Arun Kumar's student record with a NULL city">
</p>

The result shows Arun Kumar, whose city was temporarily set to NULL.

### Q2. Display students whose City is NOT NULL

```sql
SELECT *
FROM students
WHERE City IS NOT NULL;
```

This query retrieves students whose city information is available.

**Screenshot 2 – Students whose City is NOT NULL**

<p align="center">
  <img src="screenshots/02-students-city-is-not-null.webp" width="800" alt="Students with non-NULL city values">
</p>

The result shows the other student records with their city values present. Arun Kumar is excluded while his city remains NULL.

### Q3. Display registrations whose Score is NULL

```sql
SELECT *
FROM Registrations
WHERE Score IS NULL;
```

This query identifies registrations for which a score has not been entered.

**Screenshot 3 – Registrations whose Score is NULL**

<p align="center">
  <img src="screenshots/03-registrations-score-is-null.webp" width="800" alt="Registrations with NULL scores">
</p>

The result shows RegistrationID 5 and RegistrationID 9, whose scores are NULL.

### Q4. Display registrations whose Score is NOT NULL

```sql
SELECT *
FROM Registrations
WHERE Score IS NOT NULL;
```

This query retrieves registrations that have a recorded score.

**Screenshot 4 – Registrations whose Score is NOT NULL**

<p align="center">
  <img src="screenshots/04-registrations-score-is-not-null.webp" width="800" alt="Registrations with non-NULL scores">
</p>

The result shows registrations with available score values. Registrations 5 and 9 are excluded because their scores are NULL.

### Q5. Display students whose CGPA is NULL

```sql
SELECT *
FROM students
WHERE CGPA IS NULL;
```

This query checks whether any student has a missing CGPA value.

**Screenshot 5 – Students whose CGPA is NULL**

<p align="center">
  <img src="screenshots/05-students-cgpa-is-null.webp" width="800" alt="Empty result for students whose CGPA is NULL">
</p>

The result is empty because all current student records have a CGPA value.

## SQL concepts learned

| Operator | Purpose | Example |
|---|---|---|
| `IS NULL` | Finds records with missing values | `City IS NULL` |
| `IS NOT NULL` | Finds records with available values | `Score IS NOT NULL` |

## Important observations

- `NULL` represents missing, unknown, or unavailable information.
- Use `IS NULL` to find NULL values.
- Use `IS NOT NULL` to find values that are not NULL.
- Do not use `= NULL` or `<> NULL` to test for NULL values.
- The city of StudentID 1 is temporarily changed to NULL for this activity and restored to `Kochi` at the end of the SQL script.
- The supplied registration data already contains NULL scores for RegistrationID 5 and 9.
- No student currently has a NULL CGPA, so Q5 returns an empty result.

## Summary

In this activity, five SQL queries were performed using `IS NULL` and `IS NOT NULL`. A student city value was temporarily set to NULL to demonstrate missing-value detection. The queries were used to identify students with missing or available city values, registrations with missing or available scores, and students with missing CGPA values.

---

**Practical:** MCA MySQL Practical  
**Activity:** 15 – Using IS NULL and IS NOT NULL  
**SQL file:** `Activity-15-Null.sql`
