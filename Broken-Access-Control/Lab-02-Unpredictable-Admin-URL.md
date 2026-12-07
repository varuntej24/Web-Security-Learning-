Vulnerability:
Broken Access Control

Type:
Vertical Privilege Escalation

How I Found It:
Inspected JavaScript source code and discovered a hidden administrative endpoint.

Parameter:
N/A

Root Cause:
The application relied on an unpredictable URL instead of enforcing server-side authorization.

Impact:
Unauthorized users could access administrative functionality.

Fix:
Implement server-side role validation on all administrative endpoints.

Severity:
High

Lesson Learned:
Unpredictable URLs are not a replacement for access control.
