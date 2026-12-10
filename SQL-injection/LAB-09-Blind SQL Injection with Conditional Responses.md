# Blind SQL Injection with Conditional Responses

## Vulnerability

Blind SQL Injection

## Objective

Extract administrator credentials by observing differences in application responses.

## Discovery

The tracking cookie parameter was vulnerable to SQL Injection.

The application displayed a different response when the SQL condition evaluated to TRUE compared to FALSE.

## Exploitation Steps

1. Verified the parameter was injectable.
2. Confirmed the users table existed.
3. Confirmed that the administrator user existed.
4. Determined the length of the administrator password.
5. Used conditional queries to test password characters one by one.
6. Reconstructed the administrator password.
7. Logged in as administrator.

## Root Cause

User-controlled input was incorporated into SQL queries without parameterization.

## Impact

An attacker could extract sensitive data from the database without the application directly displaying query results.

## Severity

Critical

## Remediation

- Use parameterized queries.
- Apply least-privilege database permissions.
- Prevent database errors and information leakage.
- Monitor abnormal query behavior.

## Key Takeaway

Blind SQL Injection relies on observing differences in application behavior rather than directly viewing database contents.
