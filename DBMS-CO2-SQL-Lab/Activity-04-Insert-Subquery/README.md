# Day 04 – Inserting Records Using a Subquery (MySQL)

## Objective

This practical demonstrates how to insert records into one table by retrieving selected records from another table using `INSERT INTO ... SELECT` and a subquery.

The scholarship eligibility condition is **CGPA greater than or equal to 8.0**.

## Database and tables

The SQL script selects the `StudentManagement` database:

```sql
USE StudentManagement;
```

It uses the following tables:

| Table | Purpose |
|---|---|
| `students` | Stores the original student details and CGPA. |
| `ScholarshipStudents` | Stores students who meet the scholarship eligibility condition. |

## Operations performed

### Q1. Insert all eligible students into ScholarshipStudents

```sql
INSERT INTO ScholarshipStudents
    (StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM students
WHERE CGPA >= 8.0;
```

This query selects students whose CGPA is at least `8.0` from the `students` table and inserts their ID, name, department, and CGPA into `ScholarshipStudents`.

### Q2. Display all scholarship records

```sql
SELECT * FROM ScholarshipStudents;
```

This query displays the records inserted into the scholarship table by the first `INSERT INTO ... SELECT` statement.

**Screenshot – Initial scholarship records (Q1 and Q2)**

![Initial scholarship students](screenshots/q1-initial-scholarship-students.webp)

The result grid shows the scholarship records after the initial insertion.

### Q3. Update a student's CGPA to make the student eligible

```sql
UPDATE students
SET CGPA = 8.10
WHERE StudentID = 3;
```

This query changes the CGPA of student `3` to `8.10`. The student now meets the scholarship eligibility condition of `CGPA >= 8.0`.

### Q4. Insert newly eligible students using another subquery

```sql
INSERT INTO ScholarshipStudents
    (StudentID, StudentName, Department, CGPA)
SELECT s.StudentID, s.StudentName, s.Department, s.CGPA
FROM students s
WHERE s.CGPA >= 8.0
AND NOT EXISTS (
    SELECT 1
    FROM ScholarshipStudents ss
    WHERE ss.StudentID = s.StudentID
);
```

This query selects students who currently meet the CGPA condition but are not already present in `ScholarshipStudents`.

The `NOT EXISTS` subquery checks whether a matching `StudentID` is already stored in the scholarship table. This prevents duplicate primary-key values from being inserted.

### Q5. Verify the final scholarship records

```sql
SELECT * FROM ScholarshipStudents;
```

This query displays the final scholarship list after the CGPA update and the second insertion.

**Screenshot – Final scholarship records (Q3, Q4 and Q5)**

![Final scholarship students](screenshots/q5-final-scholarship-students.webp)

The final result grid includes student `3` (Rahul Das) with CGPA `8.10`, showing that the newly eligible student was added. The existing scholarship records are retained.

## SQL concepts learned

| SQL concept | Purpose |
|---|---|
| `INSERT INTO ... SELECT` | Inserts query results directly into another table. |
| `WHERE` | Selects only students whose CGPA is at least 8.0. |
| Subquery | Runs a query inside another SQL statement. |
| `UPDATE` | Modifies the CGPA of an existing student. |
| `NOT EXISTS` | Prevents inserting a student who is already in the scholarship table. |
| Primary key | Ensures each scholarship student ID is unique. |

## Important observation

The first `INSERT INTO ... SELECT` statement should be executed only once for the initial population. Running it again without duplicate protection can produce **Error 1062: Duplicate entry**, because `StudentID` is the primary key of `ScholarshipStudents`.

The second insertion uses `NOT EXISTS` so that only newly eligible students are inserted.

---

**Practical:** MCA MySQL Practical  
**Activity:** 4 – Inserting Records Using a Subquery  
**SQL file:** `Day-04-Insert-Subquery.sql`
