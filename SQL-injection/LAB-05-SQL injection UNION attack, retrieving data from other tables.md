# SQL Injection UNION Attack - Retrieving Data From Other Tables

## Vulnerability

SQL Injection

## Objective

Retrieve sensitive information from another database table using a UNION attack.

## Discovery

The application was vulnerable to UNION-based SQL Injection.

Previous testing revealed:

- 3 columns existed.
- Text data could be displayed.
- UNION queries were accepted.

## Exploitation Steps

1. Determined the query returned 3 columns.
2. Identified columns capable of displaying text.
3. Injected a UNION query to retrieve data from the users table.

```sql
' UNION SELECT username,password,NULL FROM users--
```

4. Sent the request.
5. Observed usernames and passwords displayed in the application's response.

## Root Cause

User-controlled input was directly concatenated into an SQL statement.

## Impact

An attacker could retrieve sensitive data from arbitrary database tables, including user credentials.

## Severity

Critical

## Remediation

- Use parameterized queries (prepared statements).
- Avoid dynamic query construction.
- Use least-privilege database accounts.
- Implement input validation and secure coding practices.

## Key Takeaway

UNION SQL Injection allows attackers to retrieve data from other tables by combining malicious queries with legitimate application queries.
