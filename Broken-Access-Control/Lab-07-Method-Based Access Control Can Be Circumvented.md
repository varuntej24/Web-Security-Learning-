Vulnerability:
Broken Access Control

Type:
Vertical Privilege Escalation

Discovery:
Observed that administrative role modifications were performed using a POST request.

Exploitation:
Captured the request.
Replaced the administrator session with a normal user's session.
Changed the HTTP method from POST to GET.
Sent the modified request.

Root Cause:
Authorization checks were enforced only for specific HTTP methods.

Impact:
A normal user could perform administrative actions and gain elevated privileges.

Fix:
Perform authorization checks on every request regardless of the HTTP method.

Severity:
High

Key Takeaway:
Authorization must be independent of HTTP methods.
