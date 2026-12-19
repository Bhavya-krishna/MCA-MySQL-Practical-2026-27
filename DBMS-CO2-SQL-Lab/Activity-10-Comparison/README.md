# Activity 10 – Conditional Restrictions: Comparison Operators

## Objective

This practical demonstrates how SQL comparison operators filter records according to specified conditions. The queries identify students based on CGPA, training programmes based on fees, and registrations based on scores.

## Database

The SQL script selects the `StudentManagement` database:

```sql
USE StudentManagement;
```

The queries use the `students`, `TrainingPrograms`, and `Registrations` tables.

## Queries performed

### Q1. Display students whose CGPA is greater than 8.0

```sql
SELECT *
FROM students
WHERE CGPA > 8.0;
```

The greater-than (`>`) operator returns students whose CGPA is strictly above 8.0. A CGPA equal to 8.0 would not satisfy this condition.

**Screenshot 1 – CGPA greater than 8.0**

<p align="center">
  <img src="screenshots/01-cgpa-greater-than-8.webp" width="800" alt="Students whose CGPA is greater than 8.0">
</p>

### Q2. Display students whose CGPA is less than 6.0

```sql
SELECT *
FROM students
WHERE CGPA < 6.0;
```

The less-than (`<`) operator returns students whose CGPA is strictly below 6.0.

**Screenshot 2 – CGPA less than 6.0**

<p align="center">
  <img src="screenshots/02-cgpa-less-than-6.webp" width="800" alt="Empty result for students whose CGPA is less than 6.0">
</p>

The result is empty because none of the current student records has a CGPA below 6.0.

### Q3. Display students whose CGPA is equal to 8.5

```sql
SELECT *
FROM students
WHERE CGPA = 8.5;
```

The equality (`=`) operator returns only students whose CGPA is exactly 8.5.

**Screenshot 3 – CGPA equal to 8.5**

<p align="center">
  <img src="screenshots/03-cgpa-equal-to-8-5.webp" width="800" alt="Result for students whose CGPA is equal to 8.5">
</p>

No matching student is shown because the current data does not contain a CGPA equal to 8.5.

### Q4. Display students whose CGPA is not equal to 7.0

```sql
SELECT *
FROM students
WHERE CGPA <> 7.0;
```

The not-equal-to (`<>`) operator returns students whose CGPA differs from 7.0. In the supplied dataset, all student CGPAs are different from 7.0, so all student records are returned.

**Screenshot 4 – CGPA not equal to 7.0**

<p align="center">
  <img src="screenshots/04-cgpa-not-equal-to-7.webp" width="800" alt="Students whose CGPA is not equal to 7.0">
</p>

### Q5. Display students whose CGPA is greater than or equal to 7.0

```sql
SELECT *
FROM students
WHERE CGPA >= 7.0;
```

The greater-than-or-equal-to (`>=`) operator returns students whose CGPA is 7.0 or higher. All students in the supplied dataset satisfy this condition.

**Screenshot 5 – CGPA greater than or equal to 7.0**

<p align="center">
  <img src="screenshots/05-cgpa-greater-than-or-equal-to-7.webp" width="800" alt="Students whose CGPA is greater than or equal to 7.0">
</p>

### Q6. Display students whose CGPA is less than or equal to 6.5

```sql
SELECT *
FROM students
WHERE CGPA <= 6.5;
```

The less-than-or-equal-to (`<=`) operator returns students whose CGPA is 6.5 or lower.

**Screenshot 6 – CGPA less than or equal to 6.5**

<p align="center">
  <img src="screenshots/06-cgpa-less-than-or-equal-to-6-5.webp" width="800" alt="Empty result for students whose CGPA is less than or equal to 6.5">
</p>

The result is empty because none of the current student records has a CGPA of 6.5 or lower.

### Q7. Display training programmes whose fees are greater than ₹5,000

```sql
SELECT *
FROM TrainingPrograms
WHERE Fee > 5000;
```

The greater-than (`>`) operator filters the `TrainingPrograms` table and returns programmes with fees strictly above 5,000.

**Screenshot 7 – Programme fees greater than 5,000**

<p align="center">
  <img src="screenshots/07-programme-fees-greater-than-5000.webp" width="800" alt="Training programmes with fees greater than 5000">
</p>

The supplied result shows Web Development and Data Science.

### Q8. Display registrations where the score is less than 50

```sql
SELECT *
FROM Registrations
WHERE Score < 50;
```

The less-than (`<`) operator returns registrations with scores below 50.

**Screenshot 8 – Registration scores less than 50**

<p align="center">
  <img src="screenshots/08-registration-scores-less-than-50.webp" width="800" alt="Empty result for registration scores less than 50">
</p>

The result is empty because there are no registration scores below 50 in the current data. Rows with a `NULL` score are not returned because a comparison with `NULL` does not evaluate to TRUE.

## Comparison operators covered

| Operator | Meaning | Example |
|---|---|---|
| `>` | Greater than | `CGPA > 8.0` |
| `<` | Less than | `CGPA < 6.0` |
| `=` | Equal to | `CGPA = 8.5` |
| `<>` | Not equal to | `CGPA <> 7.0` |
| `>=` | Greater than or equal to | `CGPA >= 7.0` |
| `<=` | Less than or equal to | `CGPA <= 6.5` |

## Important observations

- An empty result is valid when no records satisfy the specified condition.
- `>` and `<` exclude values equal to the comparison value.
- `>=` and `<=` include values equal to the comparison value.
- `<>` selects values that are different from the specified value.
- Comparisons with `NULL` do not evaluate to TRUE. Use `IS NULL` or `IS NOT NULL` when checking for NULL values.

## Summary

In this activity, eight SQL queries were executed using comparison operators to filter student records by CGPA, training programmes by fee, and registrations by score.

---

**Practical:** MCA MySQL Practical  
**Activity:** 10 – Conditional Restrictions: Comparison Operators  
**SQL file:** `Activity-10-Comparison.sql`
