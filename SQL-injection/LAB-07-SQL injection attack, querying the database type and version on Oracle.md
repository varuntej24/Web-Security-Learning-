# SQL Injection Attack - Querying Database Type and Version (Oracle)

## Vulnerability

SQL Injection

## Objective

Identify the database type and version using UNION-based SQL Injection.

## Discovery

The application was vulnerable to UNION-based SQL Injection.

Testing revealed that the query returned two columns and both columns accepted text.

## Exploitation Steps

1. Verified text-based UNION injection:

```sql
' UNION SELECT 'abc','def' FROM dual--
```

2. Confirmed Oracle-specific syntax by using the DUAL table.

3. Retrieved the database version:

```sql
' UNION SELECT banner,'def' FROM v$version--
```

4. Observed Oracle version information in the application response.

## Root Cause

User-controlled input was directly incorporated into SQL queries without parameterization.

## Impact

An attacker could identify the database technology and version, enabling more targeted attacks.

## Remediation

- Use parameterized queries.
- Avoid dynamic SQL query construction.
- Restrict access to system metadata tables.

## Key Takeaway

Different databases use different syntax and system tables. Database fingerprinting helps identify the correct attack techniques for further exploitation.
