# SQL Injection UNION Attack - Finding a Column Containing Text

## Vulnerability

SQL Injection

## Objective

Identify which column in the original query can display textual data.

## Discovery

The application was vulnerable to UNION-based SQL Injection.

A previous test determined that the query returned 3 columns.

## Exploitation Steps

1. Verified the query contained 3 columns.

2. Tested text values in different positions:

```sql
' UNION SELECT 'test',NULL,NULL--
```

```sql
' UNION SELECT NULL,'test',NULL--
```

```sql
' UNION SELECT NULL,NULL,'test'--
```

3. Observed that the text appeared when placed in the second column.

4. Determined that column 2 accepts string data.

## Root Cause

User-controlled input was directly included in an SQL query.

## Why This Matters

Before extracting usernames, passwords, or emails, an attacker must locate a column capable of displaying text.

## Impact

This information enables further UNION-based attacks and database enumeration.

## Remediation

Use parameterized queries and avoid dynamically building SQL statements with user input.

## Key Takeaway

Successful UNION attacks require both the correct number of columns and at least one column capable of displaying text.
