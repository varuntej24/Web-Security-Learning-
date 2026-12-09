# SQL Injection in WHERE Clause Allowing Retrieval of Hidden Data

## Vulnerability

SQL Injection

## Discovery

The category parameter was reflected in the SQL query without proper sanitization or parameterization.

## Exploitation Steps

1. Navigated to a product category.
2. Intercepted the request.
3. Modified the category parameter.
4. Injected:

   ' OR 1=1--

5. Sent the request.
6. Hidden and unreleased products were displayed.

## Root Cause

User-controlled input was concatenated directly into an SQL query.

## Impact

An attacker could bypass application logic and retrieve data that should not be visible.

## Remediation

Use parameterized queries (prepared statements) and avoid concatenating user input into SQL statements.

## Severity

High

## Key Takeaway

User input changed the SQL query logic, causing the database to return unintended data.
