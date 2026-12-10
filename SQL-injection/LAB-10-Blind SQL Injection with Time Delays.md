# Blind SQL Injection with Time Delays

## Vulnerability

Blind SQL Injection

## Type

Time-Based Blind SQL Injection

## Objective

Confirm SQL Injection by inducing a delay in the database response.

## Discovery

The application did not display database errors or query results directly.

A time-based technique was used to determine whether SQL Injection was possible by forcing the database to delay its response.

## Exploitation Steps

1. Intercepted a request using Burp Suite.
2. Identified the TrackingId cookie as a potential injection point.
3. Injected a PostgreSQL sleep function into the parameter.

```sql
' || pg_sleep(10)--
```

4. Sent the modified request.
5. Observed that the response took approximately 10 seconds to return.
6. Confirmed that the injected SQL statement was executed by the database.

## Root Cause

User-controlled input was incorporated directly into an SQL query without proper parameterization.

## Why It Worked

The injected payload executed the PostgreSQL function:

```sql
pg_sleep(10)
```

which instructed the database to wait for 10 seconds before returning the response. The delay confirmed that the application was executing attacker-controlled SQL.

## Impact

An attacker can:

- Confirm the presence of SQL Injection
- Extract sensitive information when no output is visible
- Enumerate database content using timing differences
- Perform complete Blind SQL Injection attacks

## Severity

High

## Remediation

- Use parameterized queries (prepared statements)
- Avoid dynamic SQL query construction
- Validate and sanitize user input
- Apply least-privilege database permissions
- Monitor for abnormal query execution times

## Key Takeaway

Time-Based Blind SQL Injection does not require error messages or visible data. Attackers can infer information by observing intentional delays in application responses.

## Interview Question

### What is Time-Based Blind SQL Injection?

Time-Based Blind SQL Injection occurs when an application does not return database results or error messages directly. An attacker uses database delay functions such as `pg_sleep()` to infer information based on response times.

### How do you identify it?

By injecting a database delay function and observing whether the application's response time increases as expected.

## Lab Summary

Vulnerability: Blind SQL Injection

Type: Time-Based Blind SQL Injection

Injection Point: TrackingId Cookie

Technique: Database Delay Function

Database Function Used:

```sql
pg_sleep(10)
```

Result:

```text
Server response delayed by approximately 10 seconds,
confirming successful SQL Injection.
```

Lesson Learned:

```text
When data is not visible and no errors are returned,
time can be used as the communication channel between
the attacker and the database.
```
