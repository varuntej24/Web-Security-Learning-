Referer-Based Access Control
Objective
Understand how applications incorrectly rely on the HTTP Referer header to enforce authorization and how this can lead to privilege escalation.

Vulnerability
Broken Access Control

Type
Vertical Privilege Escalation

Discovery
While testing administrative functionality, I observed that the application used the Referer header as part of its authorization logic. Requests sent without the expected Referer header were denied, while requests containing the expected Referer value were accepted.

Exploitation Steps
Logged in as administrator and upgraded the user "carlos".

Intercepted the administrative role modification request using Burp Suite.

Logged out and logged in as the normal user "wiener".

Captured a request from Wiener's account and copied the session cookie.

Replaced the administrator session cookie in the captured admin request with Wiener's session cookie.

Removed the Referer header and sent the request.

The server responded with an unauthorized response (403 Forbidden).

Added the Referer header back:

Referer: https://LAB-ID/admin

Sent the request again.

The server responded with 200 OK and processed the administrative action successfully.

Root Cause
The application trusted the client-controlled Referer header to determine whether a user was authorized to perform administrative actions. Because HTTP headers can be modified by users, they should never be used as a security boundary.

Impact
A normal user could perform administrative actions by forging a Referer header. This could lead to:

Privilege escalation
Unauthorized role modifications
Administrative functionality abuse
Loss of application integrity
Remediation
Never rely on the Referer header for authorization decisions.
Enforce authorization checks server-side.
Validate user roles and permissions for every sensitive action.
Use a centralized access control mechanism across the application.
Deny access by default unless explicitly authorized.
Key Takeaway
HTTP headers are user-controlled. Authorization decisions must always be enforced server-side and should never depend on the Referer header.

Interview Question
Why is Referer-based access control insecure?
The Referer header is controlled by the client and can be modified using tools such as Burp Suite. If an application relies on the Referer header for authorization, an attacker can forge the header and gain unauthorized access to sensitive functionality.

Lab Summary
Vulnerability: Broken Access Control

Type: Vertical Privilege Escalation

Attack Vector: Referer Header Manipulation

Severity: High

Lesson Learned: Never trust client-controlled headers for authorization decisions.
