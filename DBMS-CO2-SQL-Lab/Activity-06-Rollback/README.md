# Activity 06 – Transaction Management: ROLLBACK and COMMIT

## Objective

This practical demonstrates how MySQL transaction management can undo an incorrect, uncommitted update using `ROLLBACK`, and permanently save a later update using `COMMIT`.

The practical uses **ProgramID 2 – Web Development** in the `TrainingPrograms` table.

## Database and table

The SQL script selects the `StudentManagement` database and performs the operations on `TrainingPrograms`.

```sql
USE StudentManagement;
```

## Q1. Display the current fee

```sql
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 2;
```

This query displays the current fee before the transaction begins.

**Screenshot 1 – Original fee before the incorrect update**

![Original fee before rollback](screenshots/01-original-fee-before-rollback.webp)

The result shows the current fee as **5500.00**.

## Q2. Start a transaction and update the fee to an incorrect amount

```sql
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = 1000
WHERE ProgramID = 2;
```

`START TRANSACTION` begins an explicit transaction. The fee is changed to `1000.00` to simulate an accidental or incorrect modification.

## Q3. Display the modified fee

```sql
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 2;
```

This query displays the modified value before rollback.

**Screenshot 2 – Incorrectly modified fee**

![Incorrect fee before rollback](screenshots/02-incorrect-fee-before-rollback.webp)

The result shows the temporary fee as **1000.00**.

## Q4. Execute ROLLBACK

```sql
ROLLBACK;
```

`ROLLBACK` cancels changes made in the current transaction that have not been committed. The incorrect fee update is undone.

## Q5. Verify that the original fee is restored

```sql
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 2;
```

This query checks the fee after rollback.

**Screenshot 3 – Fee restored after ROLLBACK**

![Fee restored after rollback](screenshots/03-fee-restored-after-rollback.webp)

The result shows that the fee has returned to **5500.00**, confirming that the uncommitted update was rolled back.

## Q6. Perform another update and execute COMMIT

```sql
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 2;

COMMIT;
```

A new transaction is started. The fee is increased by `500.00`, and `COMMIT` permanently saves the change.

The final query verifies the committed value:

```sql
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 2;
```

**Screenshot 4 – Fee after COMMIT**

![Fee after commit](screenshots/04-fee-after-commit.webp)

The result shows the final fee as **6000.00**, confirming that the second update was committed successfully.

## Result summary

| Stage | Fee |
|---|---:|
| Original fee before the first transaction | 5500.00 |
| Incorrect fee during the first transaction | 1000.00 |
| Fee after `ROLLBACK` | 5500.00 |
| Fee after the second update and `COMMIT` | 6000.00 |

## Difference between ROLLBACK and COMMIT

| `ROLLBACK` | `COMMIT` |
|---|---|
| Cancels uncommitted changes in the current transaction. | Permanently saves the transaction's changes. |
| Restores the previous committed state for rolled-back changes. | Makes the changes durable. |
| Used to undo the incorrect fee of 1000.00. | Used to save the fee increase to 6000.00. |

## Important practical notes

- Rollback works with transactional storage engines such as **InnoDB**.
- `ROLLBACK` can undo changes only while they remain uncommitted.
- Once a transaction is committed, a later `ROLLBACK` cannot undo it.
- Avoid executing DDL statements such as `CREATE`, `ALTER`, or `DROP` between the update and rollback exercises. Many MySQL DDL statements cause implicit commits.
- The first transaction is rolled back before the second transaction begins. The second transaction is committed separately.

## SQL concepts learned

- `START TRANSACTION`
- `UPDATE`
- `SELECT`
- `ROLLBACK`
- `COMMIT`
- Transaction management

---

**Practical:** MCA MySQL Practical  
**Activity:** 06 – Transaction Management: ROLLBACK  
**SQL file:** `Activity-06-Rollback.sql`
