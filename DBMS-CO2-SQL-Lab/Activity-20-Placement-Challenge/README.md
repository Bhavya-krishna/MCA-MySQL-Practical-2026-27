# Activity 20: Consolidated Challenge – Placement Officer's Report

**Database:** `StudentManagement`  
**Tables used:** `Students`, `TrainingPrograms`, `Registrations`, `ScholarshipStudents`  
**File:** `Activity-20-Placement-Challenge.sql`

## Objective

This activity combines the SQL concepts practised in Module 2 to prepare a placement eligibility report. It covers filtering, comparison operators, subqueries, pattern matching, joins, arithmetic expressions, data modification and transaction management.

> **Execution note:** The SQL file uses the existing database and table names. Run the statements in order, and make sure the database contains the expected tables before execution.

---

## 1. Display students belonging to selected departments

```sql
SELECT *
FROM Students
WHERE Department IN ('Mathematics', 'Commerce');
```

The `IN` operator selects students whose department matches one of the listed values.

**Dataset note:** The activity brief mentions MCA and MBA, but the supplied SQL uses `Mathematics` and `Commerce`. These are the department names present in the current dataset, so the query was retained as executed.

![Result of the department filter](screenshots/01-department-filter.webp)

## 2. Identify students with CGPA above 8.0

```sql
SELECT *
FROM Students
WHERE CGPA > 8.0;
```

The `>` comparison operator returns students whose CGPA is strictly greater than 8.0. A CGPA equal to 8.0 would not be included.

![Students with CGPA above 8.0](screenshots/02-cgpa-above-8.webp)

## 3. Identify students whose CGPA is higher than every BCA student's CGPA

```sql
SELECT *
FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);
```

The subquery retrieves the CGPAs of students in the BCA department. `> ALL` checks whether an outer-query student's CGPA is greater than every value returned by that subquery.

**Important observation:** The current dataset shown in the practical does not contain a `BCA` department. Therefore, the subquery returns no rows. In MySQL, a comparison using `> ALL` against an empty result set is true, so all outer rows with a non-NULL CGPA can be returned. The screenshot showing the full student list is consistent with this behaviour. If BCA records are added, the result will be evaluated against their CGPAs.

![Result of the ALL subquery](screenshots/03-higher-than-all-bca-cgpas.webp)

## 4. Display students from selected cities

```sql
SELECT *
FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');
```

The `IN` operator filters students whose city is Kottayam, Idukki or Ernakulam.

![Students from the selected cities](screenshots/04-selected-cities.webp)

## 5. Find students whose names start with A and whose CGPA is above 7.0

```sql
SELECT *
FROM Students
WHERE StudentName LIKE 'A%'
AND CGPA > 7.0;
```

`LIKE 'A%'` matches names beginning with the letter A. The `%` wildcard represents zero or more characters. The `AND` operator ensures that the CGPA condition must also be satisfied.

![Names beginning with A and CGPA above 7.0](screenshots/05-name-starts-a-and-cgpa.webp)

## 6. Find students within a CGPA range, excluding a city

```sql
SELECT *
FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND City <> 'Kottayam';
```

`BETWEEN 7.0 AND 9.0` includes both boundary values. The `<>` operator excludes students from Kottayam.

![CGPA range excluding Kottayam](screenshots/06-cgpa-range-excluding-kottayam.webp)

## 7. Identify students who completed training and scored above 75

```sql
SELECT
    S.StudentID,
    S.StudentName,
    R.ProgramID,
    R.Status,
    R.Score
FROM Students S
INNER JOIN Registrations R
ON S.StudentID = R.StudentID
WHERE R.Status = 'Completed'
AND R.Score > 75;
```

An `INNER JOIN` combines student details with their registration details using the common `StudentID`. The `WHERE` clause returns only completed registrations with scores greater than 75.

![Completed registrations with scores above 75](screenshots/07-completed-training-score-above-75.webp)

## 8. Identify students who have not received training scores

```sql
SELECT
    S.StudentID,
    S.StudentName,
    R.RegistrationID,
    R.ProgramID,
    R.Status,
    R.Score
FROM Students S
INNER JOIN Registrations R
ON S.StudentID = R.StudentID
WHERE R.Score IS NULL;
```

`IS NULL` identifies registrations where the score has not been entered. The join displays the corresponding student information.

![Registrations with NULL scores](screenshots/08-registrations-without-scores.webp)

## 9. Calculate the training fee after a 10% discount

```sql
SELECT
    ProgramID,
    ProgramName,
    Fee,
    Fee * 0.10 AS Discount,
    Fee * 0.90 AS DiscountedFee
FROM TrainingPrograms;
```

The query calculates the discount amount as 10% of the original fee and the discounted fee as 90% of the original fee. The `AS` keyword assigns readable column aliases. The original table values are not changed.

![Training fees after a 10 percent discount](screenshots/09-training-fee-discount.webp)

## 10. Insert eligible students into ScholarshipStudents using a subquery

```sql
INSERT INTO ScholarshipStudents
    (StudentID, StudentName, Department, CGPA)
SELECT
    S.StudentID,
    S.StudentName,
    S.Department,
    S.CGPA
FROM Students S
WHERE S.CGPA >= 8.0
AND NOT EXISTS (
    SELECT 1
    FROM ScholarshipStudents SS
    WHERE SS.StudentID = S.StudentID
);

SELECT *
FROM ScholarshipStudents;
```

`INSERT INTO ... SELECT` copies eligible student details from `Students` into `ScholarshipStudents`. The eligibility condition is CGPA greater than or equal to 8.0. `NOT EXISTS` checks that the student is not already present, helping prevent duplicate primary-key errors when the statement is run again.

![ScholarshipStudents result](screenshots/10-scholarship-students.webp)

## 11. Update the status of a selected registration

```sql
UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 3;
```

The `UPDATE` statement changes the status of registration 3 to `Completed`. The `WHERE` clause restricts the update to that registration only.

**Verification query:**

```sql
SELECT *
FROM Registrations
WHERE RegistrationID = 3;
```

No screenshot was supplied for this individual update, so no result image is shown here.

## 12. Delete cancelled registrations

```sql
DELETE FROM Registrations
WHERE Status = 'Cancelled';
```

The `DELETE` statement removes all registrations whose status is `Cancelled`.

**Verification query:**

```sql
SELECT *
FROM Registrations
WHERE Status = 'Cancelled';
```

If the deletion succeeds, the verification query should return no matching records. No screenshot was supplied for this operation.

## 13. Demonstrate a transaction using COMMIT

```sql
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 1;

SELECT *
FROM TrainingPrograms
WHERE ProgramID = 1;

COMMIT;

SELECT *
FROM TrainingPrograms
WHERE ProgramID = 1;
```

The fee of training programme 1 is increased by 500. `START TRANSACTION` begins the transaction, and `COMMIT` permanently saves the change. The final `SELECT` verifies the saved fee.

![Fee after the COMMIT transaction](screenshots/13-commit-updated-fee.webp)

## 14. Demonstrate a transaction using ROLLBACK

```sql
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 1000
WHERE ProgramID = 2;

SELECT *
FROM TrainingPrograms
WHERE ProgramID = 2;

ROLLBACK;

SELECT *
FROM TrainingPrograms
WHERE ProgramID = 2;
```

The fee of programme 2 is temporarily increased by 1,000. `ROLLBACK` cancels the uncommitted change and restores the previous fee.

**Before rollback:** The temporary fee is 7,000.

![Temporary fee before ROLLBACK](screenshots/14-rollback-temporary-fee.webp)

**After rollback:** The original fee is restored to 6,000.

![Original fee restored after ROLLBACK](screenshots/14-rollback-restored-fee.webp)

**Transaction requirement:** `ROLLBACK` works for uncommitted changes in transactional storage engines such as InnoDB. Avoid executing DDL statements between the update and rollback because many MySQL DDL statements cause an implicit commit.

---

## Concepts covered

| No. | SQL concept | Application |
|---:|---|---|
| 1 | `IN` | Department filtering |
| 2 | `>` | CGPA comparison |
| 3 | `ALL`, subquery | Comparing CGPA against every BCA CGPA |
| 4 | `IN` | City filtering |
| 5 | `LIKE`, `%`, `AND` | Name pattern and CGPA filtering |
| 6 | `BETWEEN`, `<>`, `AND` | Range filtering and city exclusion |
| 7 | `INNER JOIN`, `AND` | Completed training with qualifying scores |
| 8 | `IS NULL`, `INNER JOIN` | Missing training scores |
| 9 | Arithmetic operators, `AS` | Discount calculation |
| 10 | `INSERT INTO ... SELECT`, `NOT EXISTS` | Scholarship eligibility insertion |
| 11 | `UPDATE`, `SET`, `WHERE` | Registration status update |
| 12 | `DELETE`, `WHERE` | Removing cancelled registrations |
| 13 | `START TRANSACTION`, `COMMIT` | Saving a fee update |
| 14 | `START TRANSACTION`, `ROLLBACK` | Reverting a fee update |

## Notes

- The SQL file is included unchanged from the supplied file.
- The screenshots are arranged in the same order as the corresponding operations. There are no supplied screenshots for tasks 11 and 12.
- The first query uses the actual department names in the supplied SQL (`Mathematics` and `Commerce`), rather than the MCA and MBA labels in the exercise description.
- The BCA subquery in task 3 returns no rows if the database has no BCA students. The `> ALL` behaviour for an empty subquery is explained above.
- Run data-changing statements carefully. The `UPDATE`, `DELETE`, `INSERT`, `COMMIT` and `ROLLBACK` operations can affect the database state.
