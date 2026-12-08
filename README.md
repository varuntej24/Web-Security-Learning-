# Broken Access Control - PortSwigger Web Security Academy

## Overview

This repository contains my notes, lab walkthroughs, and findings while studying Broken Access Control vulnerabilities through PortSwigger Web Security Academy.

Broken Access Control occurs when an application fails to properly enforce authorization rules, allowing users to access resources or perform actions outside their intended permissions.

## Skills Learned

- Vertical Privilege Escalation
- Horizontal Privilege Escalation
- Insecure Direct Object References (IDOR)
- Forced Browsing
- Security Misconfiguration
- Authorization Bypass
- Method-Based Access Control Bypass
- Referer-Based Access Control Bypass
- URL-Based Access Control Bypass
- Multi-Step Workflow Bypass
- Access Control Testing using Burp Suite

---

## Key Concepts

### Authentication

Authentication answers:

```text
Who are you?
```

Example:

```text
User logs in as wiener.
```

### Authorization

Authorization answers:

```text
What are you allowed to do?
```

Example:

```text
Can wiener access admin functionality?
```

### Vertical Privilege Escalation

A lower-privileged user gains access to higher-privileged functionality.

Example:

```text
User → Admin
```

### Horizontal Privilege Escalation

A user gains access to another user's data or functionality while remaining at the same privilege level.

Example:

```text
User A → User B
```

### IDOR

An application uses user-controlled identifiers without validating ownership.

Example:

```http
/account?id=123
```

↓

```http
/account?id=124
```

---

## Labs Completed

- [x] Unprotected Admin Functionality
- [x] Unprotected Admin Functionality with Unpredictable URL
- [x] User Role Controlled by Request Parameter
- [x] User ID Controlled by Request Parameter
- [x] User ID Controlled by Request Parameter with Unpredictable User IDs
- [x] User ID Controlled by Request Parameter with Password Disclosure
- [x] Method-Based Access Control Can Be Circumvented
- [x] URL-Based Access Control Can Be Circumvented
- [x] Referer-Based Access Control
- [x] Multi-Step Process with No Access Control on One Step

---

## Common Testing Questions

When reviewing a request in Burp Suite, I ask:

```text
1. Can I change the ID?

2. Can I change the role?

3. Can I access this directly?

4. Can I bypass the workflow?

5. Can I manipulate headers?

6. Can I change the HTTP method?
```

---

## Tools Used

- Burp Suite Community Edition
- PortSwigger Web Security Academy
- Google Chrome DevTools

---

## Key Takeaway

Authorization must be enforced server-side on every request.

Hidden URLs, UUIDs, cookies, headers, workflow steps, and HTTP methods should never be trusted as security controls.
