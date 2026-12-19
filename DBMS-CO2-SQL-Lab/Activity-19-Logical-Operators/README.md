# Activity 19 – Combining Logical Operators

## Objective

This practical demonstrates how to combine SQL logical operators such as `AND`, `OR`, and `NOT` with comparison operators and parentheses. Combining conditions allows records to be filtered using more than one requirement.

## Database

The SQL script selects the `StudentManagement` database:

```sql
USE StudentManagement;
```

## Queries performed

> **Dataset note:** The activity brief describes MCA and MBA departments. The supplied SQL script instead uses `Commerce`, `Computer Science`, and `Mathematics`, which are present in the current dataset. This README documents the actual SQL file and its matching screenshots without changing the queries.

### Q1. Display Commerce students whose CGPA is greater than 8.0 and who are in Semester 2 or Semester 4

```sql
SELECT *
FROM students
WHERE Department = 'Commerce'
AND CGPA > 8.0
AND (Semester = 2 OR Semester = 4);
```

The query applies three requirements:
- The department must be `Commerce`.
- The CGPA must be greater than 8.0.
- The semester must be either 2 or 4.

The parentheses group the two semester alternatives. A row must satisfy the department and CGPA conditions, as well as one of the semester conditions.

**Screenshot 1 – Commerce students with CGPA above 8.0 in Semester 2 or 4**

<p align="center">
  <img src="screenshots/01-commerce-cgpa-semester.webp" width="800" alt="Commerce students with CGPA above 8.0 in semester 2 or 4">
</p>

The displayed result contains Anjali Menon, Sneha Thomas, and Nikhil S.

### Q2. Display students from Commerce or Computer Science whose CGPA is greater than 7.5

```sql
SELECT *
FROM students
WHERE (Department = 'Commerce' OR Department = 'Computer Science')
AND CGPA > 7.5;
```

The parentheses make sure the department condition is evaluated as a group. A student must belong to either Commerce or Computer Science, and must also have a CGPA greater than 7.5.

**Screenshot 2 – Commerce or Computer Science students with CGPA above 7.5**

<p align="center">
  <img src="screenshots/02-commerce-or-computer-science-cgpa.webp" width="800" alt="Commerce or Computer Science students with CGPA above 7.5">
</p>

### Q3. Display registrations that are Completed with a score greater than 70 OR Registered with a score greater than 80

```sql
SELECT *
FROM Registrations
WHERE (Status = 'Completed' AND Score > 70)
OR (Status = 'Registered' AND Score > 80);
```

This query has two alternative groups:
- A registration is selected if its status is `Completed` and its score is greater than 70.
- A registration is also selected if its status is `Registered` and its score is greater than 80.

The `OR` between the groups means either complete group can qualify. The `AND` inside each group requires both conditions in that group to be true.

**Screenshot 3 – Registrations matching the status and score conditions**

<p align="center">
  <img src="screenshots/03-registration-status-and-score.webp" width="800" alt="Registrations matching the completed or registered score conditions">
</p>

The result shows completed registrations with scores above 70. No Registered record in the displayed data has a score above 80, so none of those rows qualify.

### Q4. Display students who are NOT from Kottayam and whose CGPA is greater than 7.0

```sql
SELECT *
FROM students
WHERE NOT City = 'Kottayam'
AND CGPA > 7.0;
```

The `NOT` operator excludes students from Kottayam. The `AND` operator additionally requires the CGPA to be greater than 7.0. Both conditions must be satisfied.

**Screenshot 4 – Students not from Kottayam with CGPA above 7.0**

<p align="center">
  <img src="screenshots/04-not-kottayam-and-cgpa.webp" width="800" alt="Students not from Kottayam with CGPA above 7.0">
</p>

### Q5. Display students whose CGPA is between 7.0 and 9.0 and who belong to Commerce or Mathematics

```sql
SELECT *
FROM students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND (Department = 'Commerce' OR Department = 'Mathematics');
```

The query requires both:
- A CGPA in the inclusive range from 7.0 to 9.0.
- A department of either `Commerce` or `Mathematics`.

The parentheses group the department alternatives. The `BETWEEN` operator includes both boundary values.

**Screenshot 5 – Students in the CGPA range and selected departments**

<p align="center">
  <img src="screenshots/05-cgpa-range-and-department.webp" width="800" alt="Students with CGPA between 7 and 9 in Commerce or Mathematics">
</p>

## Understanding combined logical operators

| Operator | Purpose |
|---|---|
| `AND` | All connected conditions must be true. |
| `OR` | At least one connected condition must be true. |
| `NOT` | Reverses a condition. |
| `BETWEEN` | Checks whether a value falls within an inclusive range. |
| `>` | Checks whether a value is greater than another value. |
| `=` | Checks whether two values are equal. |
| Parentheses `()` | Group conditions and make the intended evaluation order clear. |

## Operator precedence

In SQL, the usual logical operator precedence is:

1. `NOT`
2. `AND`
3. `OR`

Parentheses should be used whenever conditions need to be grouped explicitly. For example:

```sql
WHERE (Department = 'Commerce' OR Department = 'Computer Science')
AND CGPA > 7.5;
```

This ensures that the CGPA requirement applies to students from either department.

## Important observations

- `AND` combines conditions that must all be satisfied.
- `OR` provides alternative conditions.
- `NOT` excludes records matching a condition.
- Parentheses make complex conditions easier to read and prevent unintended results.
- `BETWEEN 7.0 AND 9.0` includes CGPA values of exactly 7.0 and 9.0.
- The supplied SQL uses the departments available in the dataset rather than MCA and MBA, as noted above.

## Summary

In this activity, five SQL queries were executed by combining `AND`, `OR`, `NOT`, comparison operators, `BETWEEN`, and parentheses. The queries filter students by department, CGPA, semester, and city, and registrations by status and score. The practical demonstrates how grouping conditions helps express more precise database searches.

---

**Practical:** MCA MySQL Practical  
**Activity:** 19 – Combining Logical Operators  
**SQL file:** `Activity-19-Logical-Operators.sql`
