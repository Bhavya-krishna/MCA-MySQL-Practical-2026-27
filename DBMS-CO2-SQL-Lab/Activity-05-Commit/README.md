# Day 05 – Transaction Management using COMMIT (MySQL)

## Objective

This practical demonstrates transaction management in MySQL by updating the fee of a training programme and permanently saving the change using `COMMIT`.

The selected programme is **Python Programming** (`ProgramID = 1`).

## Database and table

The SQL script selects the `StudentManagement` database and works with the `TrainingPrograms` table.

```sql
USE StudentManagement;
```

## Operations performed

### Q1. Display the existing fee

```sql
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;
```

This query retrieves the current fee of the selected training programme before making any changes.

**Screenshot – Existing fee before the transaction**

![Existing Python Programming fee](screenshots/q1-existing-training-fee.webp)

The result shows that Python Programming has an existing fee of **3300.00**.

### Q2. Start a transaction and increase the fee by 500

```sql
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 1;
```

- `START TRANSACTION` begins an explicit transaction.
- `UPDATE` modifies the fee of the selected programme.
- `Fee = Fee + 500` adds 500 to the existing fee.
- `WHERE ProgramID = 1` ensures that only Python Programming is updated.

### Q3. Verify the updated fee

```sql
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;
```

This query checks the new fee after the update and before the transaction is committed.

### Q4. Commit the transaction

```sql
COMMIT;
```

`COMMIT` permanently saves the changes made during the current transaction and ends that transaction.

### Q5. Verify the fee after COMMIT

```sql
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;
```

This final query checks that the updated fee remains stored after the transaction has been committed.

**Screenshot – Updated fee after the transaction**

![Updated Python Programming fee](screenshots/q3-updated-training-fee.webp)

The result shows that the fee has increased from **3300.00** to **3800.00**.

## Fee calculation

| Description | Amount |
|---|---:|
| Existing fee | 3300.00 |
| Increase | +500.00 |
| **Updated fee** | **3800.00** |

## SQL concepts learned

| SQL concept | Purpose |
|---|---|
| `START TRANSACTION` | Begins an explicit transaction. |
| `UPDATE` | Changes the selected programme's fee. |
| `SET` | Assigns the new fee using an arithmetic expression. |
| `WHERE` | Restricts the update to `ProgramID = 1`. |
| `SELECT` | Displays the fee before and after the update. |
| `COMMIT` | Permanently saves the transaction changes. |

## Important note

The transaction behaviour demonstrated here assumes that `TrainingPrograms` uses a transactional storage engine such as **InnoDB**. `COMMIT` ends the current transaction and makes the update permanent. The screenshots supplied for this practical show the fee before the update and the updated fee; the final `SELECT` in the SQL script performs the post-commit verification.

---

**Practical:** MCA MySQL Practical  
**Activity:** 5 – Transaction Management using COMMIT  
**SQL file:** `Day-05-Commit.sql`
