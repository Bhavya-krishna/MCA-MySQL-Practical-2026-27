# Activity 12 – Using IN

## Objective

This practical demonstrates how to use the SQL `IN` operator to retrieve records that match one of several specified values. It applies the operator to student departments, cities, registration statuses, training programme trainers, and semesters.

## Database

The SQL script selects the `StudentManagement` database:

```sql
USE StudentManagement;
```

## Queries performed

### Initial query – Display all student records

```sql
SELECT * FROM Students;
```

The SQL file begins by displaying all records from `Students`. This provides a view of the student data before applying the `IN` conditions.

### Q1. Display students belonging to the specified departments

```sql
SELECT *
FROM students
WHERE Department IN ('Commerce', 'Computer Science');
```

This query returns students whose department is either `Commerce` or `Computer Science`. The uploaded SQL file uses these two department names because they are present in the current dataset. The activity's example values MCA, MBA, and BCA are not present in the supplied student records.

**Screenshot 1 – Students from the selected departments**

<p align="center">
  <img src="screenshots/01-students-department-in.webp" width="800" alt="Students from Commerce and Computer Science departments">
</p>

### Q2. Display students from Kottayam, Idukki or Ernakulam

```sql
SELECT *
FROM students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');
```

This query returns students whose city is any one of the three specified cities.

**Screenshot 2 – Students from selected cities**

<p align="center">
  <img src="screenshots/02-students-city-in.webp" width="800" alt="Students from Kottayam, Idukki and Ernakulam">
</p>

### Q3. Display registrations whose status is Registered or Completed

```sql
SELECT *
FROM Registrations
WHERE Status IN ('Registered', 'Completed');
```

This query retrieves registrations whose status matches either `Registered` or `Completed`.

**Screenshot 3 – Registrations with selected statuses**

<p align="center">
  <img src="screenshots/03-registrations-status-in.webp" width="800" alt="Registrations with Registered or Completed status">
</p>

### Q4. Display training programmes conducted by John Mathew or Anu Joseph

```sql
SELECT *
FROM TrainingPrograms
WHERE Trainer IN ('John Mathew', 'Anu Joseph');
```

This query returns training programmes conducted by either of the two specified trainers.

**Screenshot 4 – Programmes conducted by selected trainers**

<p align="center">
  <img src="screenshots/04-training-programmes-trainer-in.webp" width="800" alt="Training programmes conducted by John Mathew or Anu Joseph">
</p>

### Q5. Display students belonging to Semester 2, 3 or 4

```sql
SELECT *
FROM students
WHERE Semester IN (2, 3, 4);
```

This query retrieves students whose semester is 2, 3, or 4.

**Screenshot 5 – Students from semesters 2, 3 and 4**

<p align="center">
  <img src="screenshots/05-students-semester-in.webp" width="800" alt="Students belonging to semesters 2, 3 and 4">
</p>

## Understanding IN

The `IN` operator checks whether a column value matches any value in a specified list.

For example:

```sql
WHERE Semester IN (2, 3, 4);
```

is equivalent to:

```sql
WHERE Semester = 2
   OR Semester = 3
   OR Semester = 4;
```

Both forms return the same matching records.

## SQL concepts learned

| SQL concept | Purpose |
|---|---|
| `IN` | Matches a column value against multiple specified values. |
| `WHERE` | Filters records according to a condition. |
| String values | Written inside single quotes. |
| Numeric values | Written without quotes. |
| `OR` equivalent | `IN` provides a concise alternative to multiple equality conditions joined by `OR`. |

## Important observation

- A record is returned when its column value matches at least one value in the `IN` list.
- Values that do not match any item in the list are excluded.
- The `IN` operator only filters query results. It does not modify the stored records.
- The department query uses `Commerce` and `Computer Science`, matching the actual department values in the supplied dataset.

## Summary

The practical uses `IN` to filter students by department, city, and semester, registrations by status, and training programmes by trainer. It demonstrates how multiple alternatives can be specified clearly in a single `WHERE` condition.

---

**Practical:** MCA MySQL Practical  
**Activity:** 12 – Using IN  
**SQL file:** `Activity-12-In.sql`
