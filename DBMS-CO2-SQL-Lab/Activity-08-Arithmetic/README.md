# Activity 08 – Arithmetic Operators in SQL Statements

## Objective

This practical demonstrates how SQL arithmetic operators can be used to calculate revised training fees and student performance statistics directly in `SELECT` statements.

The calculations are displayed as derived columns. They do not modify the original records in the database.

## Database

The SQL script selects the `StudentManagement` database:

```sql
USE StudentManagement;
```

The queries use the `TrainingPrograms`, `students`, and `Registrations` tables.

## Queries performed

### Q1. Display programme fee with an additional ₹500 administrative charge

```sql
SELECT
    ProgramID,
    ProgramName,
    Fee,
    Fee + 500 AS RevisedFee
FROM TrainingPrograms;
```

The addition (`+`) operator adds 500 to each programme's existing fee. `RevisedFee` is an alias for the calculated output column.

**Screenshot 1 – Revised fee with administrative charge**

![Revised fee with administrative charge](screenshots/01-administrative-charge.webp)

### Q2. Display programme fee after a 10% increase

```sql
SELECT
    ProgramID,
    ProgramName,
    Fee,
    Fee + (Fee * 0.10) AS IncreasedFee
FROM TrainingPrograms;
```

The multiplication (`*`) operator calculates 10% of the current fee. The addition (`+`) operator adds that amount to the original fee.

**Screenshot 2 – Programme fee after a 10% increase**

![Programme fee after a 10 percent increase](screenshots/02-ten-percent-increase.webp)

### Q3. Display programme fee after a 15% discount

```sql
SELECT
    ProgramID,
    ProgramName,
    Fee,
    Fee - (Fee * 0.15) AS DiscountedFee
FROM TrainingPrograms;
```

The expression `Fee * 0.15` calculates the discount amount. The subtraction (`-`) operator deducts it from the original fee.

**Screenshot 3 – Programme fee after a 15% discount**

![Programme fee after a 15 percent discount](screenshots/03-fifteen-percent-discount.webp)

### Q4. Display CGPA multiplied by 10

```sql
SELECT
    StudentID,
    StudentName,
    CGPA,
    CGPA * 10 AS PercentageEquivalent
FROM students;
```

This query multiplies each student's CGPA by 10 to display a percentage-equivalent indicator for practice purposes. It does not change the stored CGPA.

**Screenshot 4 – CGPA percentage-equivalent indicator**

![CGPA multiplied by ten](screenshots/04-cgpa-percentage-equivalent.webp)

### Q5. Display the difference between each student's CGPA and 8.0

```sql
SELECT
    StudentID,
    StudentName,
    CGPA,
    CGPA - 8.0 AS CGPADifference
FROM students;
```

This query subtracts `8.0` from each student's CGPA.

- A positive result means the CGPA is above 8.0.
- A negative result means the CGPA is below 8.0.
- A result of zero means the CGPA is exactly 8.0.

**Screenshot 5 – Difference between CGPA and 8.0**

![CGPA difference from eight](screenshots/05-cgpa-difference-from-eight.webp)

### Q6. Display registration score increased by 5 bonus marks

```sql
SELECT
    RegistrationID,
    StudentID,
    ProgramID,
    Score,
    Score + 5 AS BonusScore
FROM Registrations;
```

The addition (`+`) operator adds five marks to each non-NULL registration score. If `Score` is `NULL`, the calculated `BonusScore` also remains `NULL`.

**Screenshot 6 – Registration scores with bonus marks**

![Registration scores increased by five](screenshots/06-registration-bonus-scores.webp)

### Q7. Display remaining fee after deducting a ₹1,000 advance payment

```sql
SELECT
    ProgramID,
    ProgramName,
    Fee,
    Fee - 1000 AS RemainingFee
FROM TrainingPrograms;
```

This query subtracts an advance payment of 1,000 from each programme fee to calculate the remaining amount.

**Screenshot 7 – Remaining fee after advance payment**

![Remaining fee after advance payment](screenshots/07-remaining-fee-after-advance.webp)

## Arithmetic operators covered

| Operator | Operation | Example |
|---|---|---|
| `+` | Addition | `Fee + 500` |
| `-` | Subtraction | `Fee - 1000` |
| `*` | Multiplication | `CGPA * 10` |
| `/` | Division | `Fee / 2` |

The uploaded SQL script uses addition, subtraction, and multiplication in its seven queries. Division (`/`) is included in the operator reference above, but it is not used in the supplied script.

## Important observation

All seven queries calculate values for display only. Since they use `SELECT` rather than `UPDATE`, the original fees, CGPAs, and registration scores remain unchanged.

## SQL concepts learned

- Arithmetic operators: `+`, `-`, `*`, `/`
- Calculated columns in `SELECT` statements
- Column aliases using `AS`
- Performing calculations on numeric database values

---

**Practical:** MCA MySQL Practical  
**Activity:** 08 – Arithmetic Operators in SQL Statements  
**SQL file:** `Activity-08-Arithmetic.sql`
