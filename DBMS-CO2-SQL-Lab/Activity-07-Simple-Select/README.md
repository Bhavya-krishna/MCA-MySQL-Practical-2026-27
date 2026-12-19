# Activity 07 – Simple SELECT Statements

## Objective

This practical demonstrates how to retrieve information stored in the `StudentManagement` database using simple SQL `SELECT` statements. It covers displaying complete table records, selecting specific columns, and assigning meaningful column aliases.

## Database

The SQL script selects the `StudentManagement` database:

```sql
USE StudentManagement;
```

The queries use the following tables:

- `students` – stores student details.
- `TrainingPrograms` – stores training programme information.
- `Registrations` – stores student registration information.

## Queries performed

### Q1. Display all records from the Students table

```sql
SELECT * FROM students;
```

The asterisk (`*`) selects every column. This query displays all student records stored in the `students` table.

**Screenshot 1 – All student records**

![All student records](screenshots/01-all-student-records.webp)

### Q2. Display all records from the TrainingPrograms table

```sql
SELECT * FROM TrainingPrograms;
```

This query displays every column and every record from the `TrainingPrograms` table, including programme name, trainer, fee, and duration.

**Screenshot 2 – All training programme records**

![All training programme records](screenshots/02-all-training-programs.webp)

### Q3. Display all records from the Registrations table

```sql
SELECT * FROM Registrations;
```

This query retrieves all columns and records from the `Registrations` table, including registration ID, student ID, programme ID, registration date, status, and score.

**Screenshot 3 – All registration records**

![All registration records](screenshots/03-all-registration-records.webp)

### Q4. Display only StudentName, Department and CGPA

```sql
SELECT StudentName, Department, CGPA
FROM students;
```

Instead of retrieving every column, this query selects only the student name, department, and CGPA from the `students` table.

**Screenshot 4 – Selected student columns**

![Selected student columns](screenshots/04-selected-student-columns.webp)

### Q5. Display only ProgramName and Fee

```sql
SELECT ProgramName, Fee
FROM TrainingPrograms;
```

This query retrieves only the training programme names and their corresponding fees.

**Screenshot 5 – Programme names and fees**

![Programme names and fees](screenshots/05-program-name-and-fee.webp)

### Q6. Display StudentID, ProgramID and Status

```sql
SELECT StudentID, ProgramID, Status
FROM Registrations;
```

This query displays only the student ID, programme ID, and registration status from the `Registrations` table.

**Screenshot 6 – Selected registration columns**

![Selected registration columns](screenshots/06-selected-registration-columns.webp)

### Q7. Display student names and CGPAs using meaningful column aliases

```sql
SELECT
    StudentName AS 'Student Name',
    CGPA AS 'Academic Performance'
FROM students;
```

The `AS` keyword assigns alternative, meaningful labels to the output columns:

- `StudentName` is displayed as **Student Name**.
- `CGPA` is displayed as **Academic Performance**.

Aliases change the column headings in the query result; they do not rename the actual columns in the table.

**Screenshot 7 – Column aliases in the result**

![Student names and CGPA with aliases](screenshots/07-column-aliases.webp)

## SQL concepts learned

| SQL concept | Purpose |
|---|---|
| `SELECT` | Retrieves data from a table. |
| `FROM` | Specifies the table from which data is retrieved. |
| `*` | Selects all columns in a table. |
| Column selection | Retrieves only the requested columns. |
| `AS` | Assigns an alias to a column in the query result. |

## Summary

In this activity, seven `SELECT` queries were executed to retrieve complete records and selected columns from the `students`, `TrainingPrograms`, and `Registrations` tables. The final query demonstrated the use of column aliases to make result headings more meaningful.

---

**Practical:** MCA MySQL Practical  
**Activity:** 07 – Simple SELECT Statements  
**SQL file:** `Activity-07-Simple-Select.sql`
