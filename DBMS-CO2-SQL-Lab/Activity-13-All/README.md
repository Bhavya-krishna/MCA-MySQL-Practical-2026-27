# Activity 13 – Using ALL with a Subquery

## Objective

This practical demonstrates the SQL `ALL` operator with subqueries. `ALL` compares a value against every value returned by a subquery. A condition such as `> ALL` is true only when the outer value is greater than every value in the comparison set.

## Database

The SQL script selects the `StudentManagement` database:

```sql
USE StudentManagement;
```

## Queries performed

### Q1. Display students whose CGPA is greater than all CGPAs of students in the Commerce department

```sql
SELECT *
FROM students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM students
    WHERE Department = 'Commerce'
);
```

The inner query retrieves the CGPAs of students in the Commerce department. The outer query returns students whose CGPA is greater than every CGPA returned by the inner query.

In the supplied dataset, the highest Commerce CGPA is 8.95. Therefore, students with CGPA above 8.95 are returned.

**Screenshot 1 – Students with CGPA greater than all Commerce students**

<p align="center">
  <img src="screenshots/01-students-cgpa-greater-than-all-commerce.webp" width="800" alt="Students whose CGPA is greater than all Commerce students">
</p>

The result shows Meera Nair (9.25), Diya Paul (9.50), and Amala George (9.05).

### Q2. Display registrations whose score is greater than all scores obtained in a specified training programme

```sql
SELECT *
FROM Registrations
WHERE Score > ALL (
    SELECT Score
    FROM Registrations
    WHERE ProgramID = 1
);
```

The inner query retrieves the scores for `ProgramID = 1` (Python Programming). The outer query returns registrations whose score is greater than every score in that comparison set.

In the supplied data, the Python Programming scores are 90 and 90. Therefore, registrations with scores greater than 90 are returned.

**Screenshot 2 – Registrations with scores greater than all Python Programming scores**

<p align="center">
  <img src="screenshots/02-registrations-score-greater-than-all-python.webp" width="800" alt="Registrations with scores greater than all Python Programming scores">
</p>

The result shows registrations with scores of 92.00, 96.00, and 91.50.

### Q3. Display training programmes whose fees are greater than all fees of programmes conducted by John Mathew

```sql
SELECT *
FROM TrainingPrograms
WHERE Fee > ALL (
    SELECT Fee
    FROM TrainingPrograms
    WHERE Trainer = 'John Mathew'
);
```

The inner query retrieves the fees of programmes conducted by John Mathew. The outer query returns programmes whose fee is greater than every fee in that comparison set.

In the supplied data, John Mathew conducts Python Programming, which costs ₹3,800. Therefore, programmes with fees greater than ₹3,800 are returned.

**Screenshot 3 – Programmes with fees greater than all John Mathew programmes**

<p align="center">
  <img src="screenshots/03-programme-fees-greater-than-all-john-mathew.webp" width="800" alt="Training programmes with fees greater than all programmes conducted by John Mathew">
</p>

The result shows Web Development (₹6,000), Data Science (₹8,000), and Java Programming (₹4,000).

## Understanding ALL

For example:

```sql
WHERE CGPA > ALL (
    SELECT CGPA
    FROM students
    WHERE Department = 'Commerce'
);
```

The condition must be true for every value returned by the subquery. If the subquery returns 8.75, 8.95, and 8.15, the outer CGPA must be greater than all three values. In practice, it must be greater than the largest value, 8.95.

## Important observations

- `ALL` is used with a comparison operator such as `>`, `<`, `=`, or `<>`.
- `> ALL` requires the outer value to be greater than every value returned by the subquery.
- If the subquery returns an empty set, `> ALL` evaluates to TRUE for every outer row.
- If the subquery returns `NULL`, comparisons can evaluate to UNKNOWN and affect which rows are returned.
- The comparison set in Q3 is non-empty because John Mathew has a programme in the supplied data.

## SQL concepts learned

| SQL concept | Purpose |
|---|---|
| `ALL` | Compares a value against every value returned by a subquery. |
| Subquery | Retrieves values used by the outer query. |
| `>` | Checks whether a value is greater than another value. |
| `WHERE` | Filters records according to a condition. |

## Summary

In this activity, three SQL queries were executed using `> ALL` and subqueries. The queries identify students whose CGPA exceeds every CGPA in a selected department, registrations whose scores exceed all scores in a selected programme, and training programmes whose fees exceed all fees charged by a selected trainer.

---

**Practical:** MCA MySQL Practical  
**Activity:** 13 – Using ALL with a Subquery  
**SQL file:** `Activity-13-All.sql`
