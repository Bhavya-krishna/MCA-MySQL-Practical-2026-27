# Activity 3 – Deleting Records (MySQL)

## Objective

This practical demonstrates how to delete selected records from MySQL tables using `DELETE FROM` and `WHERE`. It also tests **referential integrity** by attempting to delete a student who is still referenced by the `Registrations` table.

## Database

The SQL script selects the `StudentManagement` database:

```sql
USE StudentManagement;
```

The practical uses these tables:

- `students`: stores student records.
- `Registrations`: stores programme registrations linked to students.

## Operations performed

### Q1. Delete a registration using its RegistrationID

```sql
DELETE FROM Registrations
WHERE RegistrationID = 3;
```

Deletes the registration whose `RegistrationID` is `3`.

### Q2. Delete all cancelled registrations

```sql
DELETE FROM Registrations
WHERE Status = 'Cancelled';
```

Deletes every registration whose status is `Cancelled`.

### Q3. Delete registrations belonging to a particular programme

```sql
DELETE FROM Registrations
WHERE ProgramID = 5;
```

Deletes all registrations associated with `ProgramID` `5`.

### Q4. Verify that the intended records have been deleted

The SQL script checks each condition with `SELECT`:

```sql
SELECT * FROM Registrations
WHERE RegistrationID = 3;

SELECT * FROM Registrations
WHERE Status = 'Cancelled';

SELECT * FROM Registrations
WHERE ProgramID = 5;
```

The screenshots below show the result grids for these checks. The grids display only the empty insert row (`NULL`) and no matching data records. This indicates that the respective `SELECT` queries returned no matching registrations after the deletion operations.

#### Screenshot 1 – Verify RegistrationID 3

![RegistrationID verification](screenshots/q1-registration-id-verification.webp)

#### Screenshot 2 – Verify cancelled registrations

![Cancelled registration verification](screenshots/q2-cancelled-registration-verification.webp)

#### Screenshot 3 – Verify registrations for ProgramID 5

![Programme registration verification](screenshots/q3-program-registration-verification.webp)

### Q5. Attempt to delete a student who has an associated registration

The final statement in the SQL script is:

```sql
DELETE FROM students
WHERE StudentID = 1;
```

**Observed MySQL error:**

```text
Error Code: 1451. Cannot delete or update a parent row:
a foreign key constraint fails
(`studentmanagement`.`registrations`,
 CONSTRAINT `registrations_ibfk_1`
 FOREIGN KEY (`StudentID`) REFERENCES `students` (`StudentID`))
```

#### Why did this error occur?

The `students` table is the **parent table**, and `Registrations` is the **child table**. The `Registrations.StudentID` column is a foreign key that references `students.StudentID`.

Student `1` still has at least one associated registration. Deleting that student would leave a registration referring to a student record that no longer exists. MySQL prevents this operation to preserve referential integrity.

The foreign key shown in the error does not specify an `ON DELETE CASCADE` action. Therefore, the deletion is rejected rather than automatically deleting the associated registrations. The error confirms that the foreign-key constraint is working as a safeguard.

To delete this student safely under the current restrictive relationship, the associated registration rows would need to be handled first, if deleting them is permitted by the task and database rules. Do not change the foreign-key rule just to suppress the error, because observing this restriction is part of the practical.

## SQL concepts learned

| SQL concept | Purpose |
|---|---|
| `DELETE FROM` | Removes rows from a table. |
| `WHERE` | Selects which rows should be deleted. |
| `SELECT` | Verifies whether matching rows remain. |
| Foreign key | Connects related records across tables. |
| Referential integrity | Prevents child records from referencing a missing parent. |
| Error 1451 | Indicates that a parent row cannot be deleted while referenced by child rows under the configured constraint. |

## Important notes

- Always review the `WHERE` condition before running a `DELETE` statement.
- A `DELETE` statement without a `WHERE` clause can remove every row in the table.
- The empty result grids verify that the three registration searches returned no matching rows at the time they were captured.
- The final error is an expected observation when a student is referenced by a registration and the foreign key uses the restrictive default behaviour.

---

**Practical:** MCA MySQL Practical  
**Activity:** 3 – Deleting Records  
**SQL file:** `Activity-03-Delete.sql`
