Vulnerability:
Broken Access Control

Type:
Vertical Privilege Escalation

How I Found It:
Examined cookies and discovered an Admin parameter.

Parameter:
Admin

Original Value:
Admin=false

Modified Value:
Admin=true

Root Cause:
The application trusted a client-controlled cookie for authorization decisions.

Impact:
A normal user could gain administrative privileges.

Fix:
Store roles server-side and perform authorization checks on each request.

Severity:
Critical

Lesson Learned:
Never trust user-controlled data for authorization.
