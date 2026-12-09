# SQL Injection Vulnerability Allowing Login Bypass

## Vulnerability

SQL Injection

## Discovery

The login functionality was vulnerable to SQL Injection through the username parameter.

## Exploitation Steps

1. Opened the login page.
2. Entered the following username:

```text
administrator'--
```

3. Entered any password.
4. Submitted the login request.
5. Successfully authenticated as the administrator.

## Root Cause

User input was concatenated directly into the SQL query without using parameterized queries.

## Why It Worked

The injected comment sequence (`--`) caused the database to ignore the password portion of the query, effectively removing password verification.

## Impact

- Authentication bypass
- Unauthorized access to administrator accounts
- Potential full application compromise

## Remediation

- Use parameterized queries (prepared statements)
- Avoid building SQL queries through string concatenation
- Apply least-privilege database permissions

## Severity

Critical

## Key Takeaway

SQL Injection can completely bypass authentication when user input is interpreted as SQL code.
