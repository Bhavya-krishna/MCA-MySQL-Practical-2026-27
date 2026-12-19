# Activity 14 – Using LIKE

## Objective

This practical demonstrates pattern matching in SQL using the `LIKE` operator and its wildcard characters `%` and `_`. These wildcards allow searches for names and programme titles based on partial text or character positions.

## Database

The SQL script selects the `StudentManagement` database:

```sql
USE StudentManagement;
```

## Queries performed

### Q1. Display students whose names begin with the letter 'A'

```sql
SELECT *
FROM students
WHERE StudentName LIKE 'A%';
```

The pattern `'A%'` matches names that start with `A`. The percent sign (`%`) represents zero or more characters after the initial letter.

**Screenshot 1 – Student names beginning with A**

<p align="center">
  <img src="screenshots/01-student-names-begin-with-a.webp" width="800" alt="Students whose names begin with A">
</p>

The result includes Arun Kumar, Anjali Menon, Akhil Joseph, and Amala George.

### Q2. Display students whose names end with the letter 'a'

```sql
SELECT *
FROM students
WHERE StudentName LIKE '%a';
```

The pattern `'%a'` matches names ending in `a`. The percent sign allows any sequence of characters before the final `a`.

**Screenshot 2 – Student names ending with a**

<p align="center">
  <img src="screenshots/02-student-names-end-with-a.webp" width="800" alt="Empty result for student names ending with a">
</p>

The result is empty because none of the current `StudentName` values ends with the letter `a`.

### Q3. Display students whose names contain the letter sequence 'an'

```sql
SELECT *
FROM students
WHERE StudentName LIKE '%an%';
```

The pattern `'%an%'` matches names containing the consecutive characters `an` anywhere in the value.

**Screenshot 3 – Student names containing an**

<p align="center">
  <img src="screenshots/03-student-names-contain-an.webp" width="800" alt="Student names containing the sequence an">
</p>

The result shows Anjali Menon.

### Q4. Display students whose names have 'a' as the second character

```sql
SELECT *
FROM students
WHERE StudentName LIKE '_a%';
```

The underscore (`_`) matches exactly one character, so the first character can be anything. The literal `a` must be the second character, and `%` matches any remaining characters.

**Screenshot 4 – Student names with a as the second character**

<p align="center">
  <img src="screenshots/04-student-names-second-character-a.webp" width="800" alt="Student names with a as the second character">
</p>

The result shows Rahul Das.

### Q5. Display training programmes whose names contain the word 'Java'

```sql
SELECT *
FROM TrainingPrograms
WHERE ProgramName LIKE '%Java%';
```

The pattern `'%Java%'` matches programme names containing `Java` anywhere in the text.

**Screenshot 5 – Training programme names containing Java**

<p align="center">
  <img src="screenshots/05-programme-names-contain-java.webp" width="800" alt="Training programme names containing Java">
</p>

The result shows Java Programming.

### Q6. Display students whose names contain exactly five characters

```sql
SELECT *
FROM students
WHERE StudentName LIKE '_____';
```

Five underscore (`_`) wildcards require exactly five characters in the entire `StudentName` value. Spaces count as characters too.

**Screenshot 6 – Student names containing exactly five characters**

<p align="center">
  <img src="screenshots/06-student-names-exactly-five-characters.webp" width="800" alt="Empty result for student names containing exactly five characters">
</p>

The result is empty because none of the current full student names contains exactly five characters.

## Understanding LIKE wildcards

| Wildcard | Meaning | Example |
|---|---|---|
| `%` | Matches zero or more characters | `'A%'` |
| `_` | Matches exactly one character | `'_a%'` |
| `_____` | Matches exactly five characters | `'_____'` |

## Important observations

- `%` can match any number of characters, including zero characters.
- `_` matches exactly one character.
- Wildcards can be placed before, after, or around a search string to control the pattern.
- In common MySQL case-insensitive collations, `LIKE` matching is case-insensitive. Actual behaviour depends on the column collation.
- Spaces are characters too. Therefore, Q6 checks the complete `StudentName` value, including any spaces.

## Summary

In this activity, six SQL queries were executed using `LIKE` to search for student names by starting letter, ending letter, contained text, character position, and exact length. A training programme search was also performed to find programme names containing `Java`. The practical demonstrates how `%` and `_` support flexible text pattern matching.

---

**Practical:** MCA MySQL Practical  
**Activity:** 14 – Using LIKE  
**SQL file:** `Activity-14-Like.sql`
