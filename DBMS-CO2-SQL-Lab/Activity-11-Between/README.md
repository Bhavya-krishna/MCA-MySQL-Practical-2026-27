# Activity 11 – Using BETWEEN

## Objective

This practical demonstrates how to filter records within a specified range using the SQL `BETWEEN ... AND` operator. It is used to shortlist students by CGPA and semester, training programmes by fee, and registrations by score.

## Database

The SQL script selects the `StudentManagement` database:

```sql
USE StudentManagement;
```

The queries use the `students`, `TrainingPrograms`, and `Registrations` tables.

## Queries performed

### Q1. Display students whose CGPA is between 7.0 and 8.5

```sql
SELECT *
FROM students
WHERE CGPA BETWEEN 7.0 AND 8.5;
```

This query returns students whose CGPA is within the range 7.0 to 8.5. Both boundary values are included.

**Screenshot 1 – Students with CGPA between 7.0 and 8.5**

<p align="center">
  <img src="screenshots/01-students-cgpa-between-7-and-8-5.webp" width="800" alt="Students whose CGPA is between 7.0 and 8.5">
</p>

The supplied result includes Rahul Das (8.10), Vishnu Raj (8.40), Akhil Joseph (7.65), and Nikhil S (8.15).

### Q2. Display students whose CGPA is between 6.0 and 7.5

```sql
SELECT *
FROM students
WHERE CGPA BETWEEN 6.0 AND 7.5;
```

This query returns students with a CGPA from 6.0 through 7.5, including both endpoints.

**Screenshot 2 – Students with CGPA between 6.0 and 7.5**

<p align="center">
  <img src="screenshots/02-students-cgpa-between-6-and-7-5.webp" width="800" alt="Empty result for students whose CGPA is between 6.0 and 7.5">
</p>

The result is empty because none of the current student records has a CGPA within this range.

### Q3. Display training programmes whose fees are between ₹3,000 and ₹8,000

```sql
SELECT *
FROM TrainingPrograms
WHERE Fee BETWEEN 3000 AND 8000;
```

This query returns training programmes with fees from 3,000 through 8,000. A fee exactly equal to either boundary is included.

**Screenshot 3 – Programme fees between ₹3,000 and ₹8,000**

<p align="center">
  <img src="screenshots/03-programme-fees-between-3000-and-8000.webp" width="800" alt="Training programmes with fees between 3000 and 8000">
</p>

The supplied result shows Python Programming, Web Development, Data Science, and Java Programming. Database Management is excluded because its fee is below ₹3,000.

### Q4. Display registrations with scores between 60 and 80

```sql
SELECT *
FROM Registrations
WHERE Score BETWEEN 60 AND 80;
```

This query returns registrations whose scores are from 60 through 80, including both boundary values.

**Screenshot 4 – Registration scores between 60 and 80**

<p align="center">
  <img src="screenshots/04-registration-scores-between-60-and-80.webp" width="800" alt="Result for registration scores between 60 and 80">
</p>

The supplied result is empty because no non-NULL registration score falls within the specified range. Rows with a `NULL` score are not returned because a comparison involving `NULL` does not evaluate to TRUE.

### Q5. Display students whose semester is between 2 and 4

```sql
SELECT *
FROM students
WHERE Semester BETWEEN 2 AND 4;
```

This query returns students studying in semesters 2, 3, or 4. Semester 2 and semester 4 are included because `BETWEEN` is inclusive.

**Screenshot 5 – Students in semesters 2 through 4**

<p align="center">
  <img src="screenshots/05-students-semester-between-2-and-4.webp" width="800" alt="Students whose semester is between 2 and 4">
</p>

The supplied result displays students from semesters 2, 3, and 4. Students in semester 1 are excluded.

## Understanding BETWEEN

`BETWEEN` checks whether a value falls within an inclusive range.

For example:

```sql
WHERE CGPA BETWEEN 7.0 AND 8.5;
```

is equivalent to:

```sql
WHERE CGPA >= 7.0 AND CGPA <= 8.5;
```

Therefore:

- The lower boundary (7.0) is included.
- Values between the boundaries are included.
- The upper boundary (8.5) is included.

## SQL concepts learned

| SQL concept | Purpose |
|---|---|
| `BETWEEN` | Checks whether a value falls within a range. |
| `AND` | Separates the lower and upper range boundaries. |
| Inclusive boundaries | Includes both the starting and ending values. |
| `WHERE` | Filters records according to a condition. |

## Important observations

- `BETWEEN` includes both boundary values.
- Values outside the specified range are excluded.
- A query can return an empty result when no records match the range.
- Comparisons involving `NULL` do not evaluate to TRUE, so rows with `NULL` values are not returned by these range conditions.

## Summary

In this activity, five SQL queries were executed using `BETWEEN ... AND` to filter students by CGPA and semester, training programmes by fee, and registrations by score. The results demonstrate that the lower and upper boundaries are included in the specified range.

---

**Practical:** MCA MySQL Practical  
**Activity:** 11 – Using BETWEEN  
**SQL file:** `Activity-11-Between.sql`
