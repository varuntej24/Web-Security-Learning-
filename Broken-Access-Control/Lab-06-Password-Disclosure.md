Vulnerability:
Insecure Direct Object Reference (IDOR)

Type:
Horizontal Privilege Escalation leading to Vertical Privilege Escalation

How I Found It:
The application used a user-controlled id parameter in the account page.

Parameter:
id

Original Value:
wiener

Modified Value:
administrator

Root Cause:
The application failed to verify ownership of account resources and exposed sensitive credentials.

Impact:
An attacker could access administrator credentials, authenticate as an administrator, and perform privileged actions.

Fix:
Implement server-side authorization checks and never expose sensitive credentials in user responses.

Severity:
Critical

Lesson Learned:
Horizontal privilege escalation can lead directly to vertical privilege escalation.
