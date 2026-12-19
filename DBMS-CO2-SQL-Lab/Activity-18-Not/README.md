# Activity 18 – Using NOT

## Objective

This practical demonstrates the SQL logical operator `NOT`, which reverses a condition. It is used to exclude records that match a specified condition or range.

## Database

The SQL script selects the `StudentManagement` database:

```sql
USE StudentManagement;
```

## Queries performed

### Q1. Display students who do NOT belong to the Computer Science department

```sql
SELECT *
FROM students
WHERE NOT Department = 'Computer Science';
```

The query returns students whose department is not `Computer Science`. It excludes Computer Science students and displays students from the other departments.

**Screenshot 1 – Students not belonging to Computer Science**

<p align="center">
  <img src="screenshots/01-students-not-computer-science.webp" width="800" alt="Students who do not belong to Computer Science">
</p>

**Note:** The activity brief specifies MCA, but the supplied SQL file uses `Computer Science`, which is present in the dataset. The screenshot also reflects the supplied query. This README documents the actual SQL without changing it.

### Q2. Display registrations whose status is NOT Cancelled

```sql
SELECT *
FROM Registrations
WHERE NOT Status = 'Cancelled';
```

The query returns registrations whose status is not `Cancelled`. For the current data, registrations with `Registered` or `Completed` status are displayed.

**Screenshot 2 – Registrations whose status is not Cancelled**

<p align="center">
  <img src="screenshots/02-registrations-not-cancelled.webp" width="800" alt="Registrations that are not cancelled">
</p>

### Q3. Display students whose CGPA is NOT between 6.0 and 8.0

```sql
SELECT *
FROM students
WHERE CGPA NOT BETWEEN 6.0 AND 8.0;
```

`NOT BETWEEN` excludes the inclusive range from 6.0 through 8.0. The query therefore returns students whose CGPA is below 6.0 or above 8.0.

**Screenshot 3 – Students whose CGPA is not between 6.0 and 8.0**

<p align="center">
  <img src="screenshots/03-students-cgpa-not-between.webp" width="800" alt="Students whose CGPA is outside the 6.0 to 8.0 range">
</p>

### Q4. Display students who are NOT from Kottayam or Idukki

```sql
SELECT *
FROM students
WHERE City NOT IN ('Kottayam', 'Idukki');
```

`NOT IN` excludes students whose city is either Kottayam or Idukki. Students from all other cities are returned.

**Screenshot 4 – Students who are not from Kottayam or Idukki**

<p align="center">
  <img src="screenshots/04-students-not-kottayam-or-idukki.webp" width="800" alt="Students from cities other than Kottayam and Idukki">
</p>

### Q5. Display training programmes whose fees are NOT between ₹3,000 and ₹8,000

```sql
SELECT *
FROM TrainingPrograms
WHERE Fee NOT BETWEEN 3000 AND 8000;
```

The query returns programmes whose fees are below ₹3,000 or above ₹8,000. The `BETWEEN` boundaries are inclusive, so fees of exactly ₹3,000 or ₹8,000 are excluded from this result.

**Screenshot 5 – Training programmes with fees outside ₹3,000 to ₹8,000**

<p align="center">
  <img src="screenshots/05-programmes-fees-not-between.webp" width="800" alt="Training programmes whose fees are outside the specified range">
</p>

The supplied result shows Database Management with a fee of ₹2,500.

## Understanding NOT

The `NOT` operator reverses a condition:

| Original condition | Result after NOT |
|---|---|
| TRUE | FALSE |
| FALSE | TRUE |
| UNKNOWN | UNKNOWN |

Common uses in this activity:

| SQL expression | Meaning |
|---|---|
| `NOT Department = 'Computer Science'` | Department is not Computer Science. |
| `NOT Status = 'Cancelled'` | Status is not Cancelled. |
| `CGPA NOT BETWEEN 6.0 AND 8.0` | CGPA is outside the inclusive range. |
| `City NOT IN ('Kottayam', 'Idukki')` | City is neither Kottayam nor Idukki. |
| `Fee NOT BETWEEN 3000 AND 8000` | Fee is outside the inclusive fee range. |

## Important observations

- `NOT` reverses the truth value of a condition.
- `NOT BETWEEN` excludes both boundary values as well as values between them.
- `NOT IN` excludes every value listed in its parentheses.
- Comparisons involving `NULL` evaluate to UNKNOWN, so rows with NULL in the tested column are not returned by these conditions.
- The supplied Q1 SQL uses `Computer Science`, not MCA, to match the provided dataset and screenshot.

## Summary

In this activity, five SQL queries were executed using `NOT`, `NOT BETWEEN`, and `NOT IN`. The queries exclude students by department, registrations by status, students by CGPA range and city, and training programmes by fee range. The practical demonstrates how negative conditions can be used to filter out unwanted records.

---

**Practical:** MCA MySQL Practical  
**Activity:** 18 – Using NOT  
**SQL file:** `Activity-18-Not.sql`
