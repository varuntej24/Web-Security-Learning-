Vulnerability:
Broken Access Control

Type:
Vertical Privilege Escalation

How I found it:
Checked robots.txt and discovered the hidden admin URL.

Parameter:
N/A

Root Cause:
The application relied on hiding the admin URL instead of enforcing server-side authorization.

Impact:
An attacker could access administrative functionality and perform unauthorized actions such as deleting users.

Fix:
Implement server-side authorization checks on every request to administrative endpoints.

Severity:
High

Lesson Learned:
Hidden functionality is not protected functionality.
