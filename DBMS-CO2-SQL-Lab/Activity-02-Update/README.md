# Day 02 – Updating Existing Records (MySQL)

This practical covers updating existing records in a MySQL database using the `UPDATE` statement. The SQL script is saved as **`Day-02-Update.sql`**.

## Objective

To practise modifying selected student, training programme, and registration records using:

- `UPDATE` to modify existing rows.
- `SET` to assign new values.
- `WHERE` to identify the rows that should be changed.
- `AND` to combine conditions.
- Arithmetic expressions to calculate an updated programme fee.

## Database and tables

The SQL script selects the `StudentManagement` database:

```sql
USE StudentManagement;
```

It works with these tables:

| Table | Purpose |
|---|---|
| `students` | Stores student details such as name, CGPA, and city. |
| `TrainingPrograms` | Stores training programme details, including the fee. |
| `Registrations` | Stores student registrations, their status, and scores. |

## Operations performed

### Q1. Change the city of a student

```sql
UPDATE students
SET city = 'Kochi'
WHERE StudentID = 1;
```

Changes the city of the student whose `StudentID` is `1` to **Kochi**. The `WHERE` condition ensures that only the selected student's record is updated.

### Q2. Update a student's CGPA

```sql
UPDATE students
SET cgpa = 8.75
WHERE StudentID = 2;
```

Sets the CGPA of the student with `StudentID` `2` to **8.75**.

### Q3. Increase a training programme fee by 10%

```sql
UPDATE TrainingPrograms
SET Fee = Fee + (Fee * 0.10)
WHERE ProgramID = 1;
```

Increases the fee of the programme with `ProgramID` `1` by 10%.

The expression `Fee + (Fee * 0.10)` calculates the new fee from the existing fee. For example, a fee of 3000 becomes 3300.

### Q4. Change a student's registration status

```sql
UPDATE Registrations
SET Status = 'Completed'
WHERE StudentID = 1
  AND ProgramID = 1
  AND Status = 'Registered';
```

Changes the status to **Completed** only when all three conditions match: the specified student, the specified programme, and the current status of `Registered`.

### Q5. Update scores for a particular programme

```sql
UPDATE Registrations
SET Score = 90
WHERE ProgramID = 1;
```

Sets the score to **90** for every registration belonging to programme `1`.

### Q6. Update the status of all registrations for a programme

```sql
UPDATE Registrations
SET Status = 'Completed'
WHERE ProgramID = 1;
```

Changes the status to **Completed** for every registration belonging to programme `1`, regardless of its previous status.

## Verification queries

The script uses `SELECT` statements to display the updated records:

```sql
SELECT * FROM students;

SELECT * FROM TrainingPrograms;

SELECT * FROM Registrations;
```

These queries help verify the changes made by the `UPDATE` statements.

## Output screenshots

The following screenshots show the result grids after executing the SQL script.

### 1. Updated student records

The result grid shows the student table, including the updated city **Kochi** for StudentID `1` and CGPA **8.75** for StudentID `2`.

![Updated student records](screenshots/students-updated.webp)

### 2. Updated training programme records

The result grid shows the updated programme fee. ProgrammeID `1` has a fee of **3300.00** after the 10% increase.

![Updated training programme records](screenshots/training-programs-updated.webp)

### 3. Updated registration records

The result grid shows registration statuses and scores after the updates. Registrations for ProgramID `1` show status **Completed** and score **90.00**.

![Updated registration records](screenshots/registrations-updated.webp)

## SQL concepts learned

| Concept | What it does in this practical |
|---|---|
| `UPDATE` | Modifies existing records in a table. |
| `SET` | Specifies the column values to be changed. |
| `WHERE` | Restricts the update to matching records. |
| `AND` | Combines multiple conditions in an update. |
| Arithmetic expression | Calculates a new fee using the existing fee. |
| `SELECT` | Displays records to verify the updates. |

## Important note

Always check the `WHERE` clause before executing an `UPDATE` statement. If `WHERE` is omitted, every row in the table may be updated.

---

**Practical:** MCA MySQL Practical – Day 02  
**Topic:** Updating Existing Records  
**SQL file:** `Day-02-Update.sql`
