# Activity 16 – Using AND

## Objective

This practical demonstrates the SQL logical operator `AND`. It combines conditions so that a record is returned only when **all specified conditions are true**.

## Database

The SQL script selects the `StudentManagement` database:

```sql
USE StudentManagement;
```

## Queries performed

### Q1. Display students whose CGPA is greater than 7.5 AND whose department is Computer Science

```sql
SELECT *
FROM students
WHERE CGPA > 7.5
AND Department = 'Computer Science';
```

The query filters the `students` table using two conditions:
- The student's CGPA must be greater than 7.5.
- The student's department must be `Computer Science`.

Both conditions must be satisfied for a student to appear in the result.

**Screenshot 1 – Students with CGPA greater than 7.5 and in Computer Science**

<p align="center">
  <img src="screenshots/01-students-cgpa-and-computer-science.webp" width="800" alt="Students with CGPA above 7.5 in Computer Science">
</p>

The result shows Arun Kumar, Rahul Das, Vishnu Raj, and Diya Paul.

**Note:** The activity brief originally mentions the MCA department, but the supplied SQL file uses `Computer Science`, which is present in the provided dataset. This README documents the actual executed SQL and screenshot without changing the supplied query.

### Q2. Display students whose CGPA is greater than 8.0 AND who belong to Semester 2

```sql
SELECT *
FROM students
WHERE CGPA > 8.0
AND Semester = 2;
```

The query returns students who have a CGPA greater than 8.0 and are in Semester 2.

**Screenshot 2 – Students with CGPA greater than 8.0 and Semester 2**

<p align="center">
  <img src="screenshots/02-students-cgpa-and-semester-2.webp" width="800" alt="Students with CGPA above 8.0 in Semester 2">
</p>

The result shows Anjali Menon, Vishnu Raj, and Nikhil S.

### Q3. Display students from Kottayam AND whose CGPA is greater than 7.0

```sql
SELECT *
FROM students
WHERE City = 'Kottayam'
AND CGPA > 7.0;
```

The query returns students whose city is Kottayam and whose CGPA is greater than 7.0.

**Screenshot 3 – Students from Kottayam with CGPA greater than 7.0**

<p align="center">
  <img src="screenshots/03-students-kottayam-and-cgpa.webp" width="800" alt="Students from Kottayam with CGPA above 7.0">
</p>

The result shows Anjali Menon and Diya Paul.

### Q4. Display registrations whose status is Completed AND whose score is greater than 70

```sql
SELECT *
FROM Registrations
WHERE Status = 'Completed'
AND Score > 70;
```

The query returns registrations that have a status of `Completed` and a score greater than 70.

**Screenshot 4 – Completed registrations with scores greater than 70**

<p align="center">
  <img src="screenshots/04-completed-registrations-and-score.webp" width="800" alt="Completed registrations with scores above 70">
</p>

The result shows RegistrationID 1, 2, 4, 8, and 10.

## Understanding AND

The `AND` operator combines two or more conditions. Every condition must evaluate to TRUE for the row to be included.

| Condition 1 | Condition 2 | Row returned? |
|---|---|---|
| TRUE | TRUE | Yes |
| TRUE | FALSE | No |
| FALSE | TRUE | No |
| FALSE | FALSE | No |

For example:

```sql
WHERE CGPA > 8.0
AND Semester = 2;
```

A student must have both a CGPA above 8.0 and Semester equal to 2.

## Important observations

- `AND` is used when all specified conditions must be satisfied.
- Each condition is evaluated for every row.
- A row is excluded if even one condition is FALSE or UNKNOWN.
- The comparison `CGPA > 7.5` does not include a CGPA exactly equal to 7.5.
- The supplied Q1 query uses `Computer Science`, rather than `MCA`, to match the actual dataset and screenshot.

## SQL concepts learned

| SQL concept | Purpose |
|---|---|
| `SELECT` | Retrieves records from a table. |
| `FROM` | Specifies the table to query. |
| `WHERE` | Filters records using conditions. |
| `AND` | Requires all combined conditions to be true. |
| `>` | Checks whether a value is greater than another value. |
| `=` | Checks whether two values are equal. |

## Summary

In this activity, four SQL queries were executed using the `AND` logical operator. The queries shortlisted students by department, CGPA, semester, and city, and filtered registrations by completion status and score. The practical demonstrates that `AND` returns only records satisfying every condition in the `WHERE` clause.

---

**Practical:** MCA MySQL Practical  
**Activity:** 16 – Using AND  
**SQL file:** `Activity-16-And.sql`
