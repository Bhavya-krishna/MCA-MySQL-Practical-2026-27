# Activity 17 – Using OR

## Objective

This practical demonstrates the SQL logical operator `OR`. It combines conditions and returns a record when at least one of the specified conditions is true.

## Database

The SQL script selects the `StudentManagement` database:

```sql
USE StudentManagement;
```

## Queries performed

### Q1. Display students belonging to either the Computer Science or Commerce department

```sql
SELECT *
FROM students
WHERE Department = 'Computer Science'
OR Department = 'Commerce';
```

The query retrieves students who belong to either department.

**Screenshot 1 – Students from Computer Science or Commerce**

<p align="center">
  <img src="screenshots/01-students-department-or.webp" width="800" alt="Students belonging to Computer Science or Commerce">
</p>

The result shows students from the Computer Science and Commerce departments.

**Note:** The activity brief mentions MCA or MBA, but the supplied SQL file uses `Computer Science` and `Commerce`, which are present in the dataset. This README documents the actual SQL and screenshot without changing the supplied query.

### Q2. Display students from either Kottayam or Idukki

```sql
SELECT *
FROM students
WHERE City = 'Kottayam'
OR City = 'Idukki';
```

The query retrieves students whose city is Kottayam or Idukki.

**Screenshot 2 – Students from Kottayam or Idukki**

<p align="center">
  <img src="screenshots/02-students-city-or.webp" width="800" alt="Students from Kottayam or Idukki">
</p>

The result shows Anjali Menon and Diya Paul from Kottayam, and Akhil Joseph from Idukki.

### Q3. Display students whose CGPA is greater than 8.5 OR whose semester is 4

```sql
SELECT *
FROM students
WHERE CGPA > 8.5
OR Semester = 4;
```

The query returns students who satisfy at least one condition: CGPA greater than 8.5 or Semester equal to 4. Students satisfying both conditions are also included, but appear only once.

**Screenshot 3 – Students with CGPA greater than 8.5 or Semester 4**

<p align="center">
  <img src="screenshots/03-students-cgpa-or-semester.webp" width="800" alt="Students with CGPA greater than 8.5 or in Semester 4">
</p>

### Q4. Display registrations whose status is either Registered OR Completed

```sql
SELECT *
FROM Registrations
WHERE Status = 'Registered'
OR Status = 'Completed';
```

The query retrieves registrations with a status of `Registered` or `Completed`. Rows with other statuses, such as `Cancelled`, are excluded.

**Screenshot status:** A screenshot for Q4 was not included with the supplied files. Run the query in MySQL Workbench and add its result screenshot to the `screenshots` folder if you want this result illustrated as well.

## Understanding OR

The `OR` operator returns a row when at least one condition evaluates to TRUE.

| Condition 1 | Condition 2 | Row returned? |
|---|---|---|
| TRUE | TRUE | Yes |
| TRUE | FALSE | Yes |
| FALSE | TRUE | Yes |
| FALSE | FALSE | No |

## Difference between AND and OR

| `AND` | `OR` |
|---|---|
| All conditions must be TRUE. | At least one condition must be TRUE. |
| Usually produces a more restrictive result. | Usually produces a broader result. |

## Important observations

- `OR` is useful when records may satisfy any one of multiple conditions.
- A row is excluded when all specified conditions are FALSE.
- The supplied Q1 query uses `Computer Science` and `Commerce`, rather than MCA and MBA, to match the available dataset and screenshot.
- Three screenshots were supplied, corresponding to Q1, Q2, and Q3. A Q4 screenshot was not supplied.

## Summary

In this activity, four SQL queries were written using the `OR` logical operator. The queries retrieve students based on department, city, CGPA, and semester, and registrations based on their status. The practical demonstrates that `OR` includes a record when at least one condition in the `WHERE` clause is satisfied.

---

**Practical:** MCA MySQL Practical  
**Activity:** 17 – Using OR  
**SQL file:** `Activity-17-Or.sql`
