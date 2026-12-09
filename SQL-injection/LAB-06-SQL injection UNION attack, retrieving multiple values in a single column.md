# SQL Injection UNION Attack - Retrieving Multiple Values in a Single Column

## Vulnerability

SQL Injection

## Objective

Retrieve multiple database values when only one column can display text.

## Discovery

The application was vulnerable to UNION-based SQL Injection.

Testing revealed:

- 2 columns were present.
- Only the second column accepted string data.

## Exploitation Steps

1. Determined the query contained two columns.
2. Identified the second column as a text-capable column.
3. Combined username and password values using string concatenation:

```sql
' UNION SELECT NULL,username||'~'||password FROM users--
```

4. Sent the request.
5. Observed usernames and passwords displayed together in the response.

## Root Cause

User-controlled input was directly incorporated into an SQL query without proper parameterization.

## Impact

An attacker could retrieve sensitive information from the database, including usernames and passwords.

## Severity

Critical

## Remediation

- Use parameterized queries.
- Avoid dynamic SQL query construction.
- Apply least-privilege database access.
- Perform secure code reviews and testing.

## Key Takeaway

When only one text column is available, multiple values can be concatenated and displayed through a single column during a UNION attack.
