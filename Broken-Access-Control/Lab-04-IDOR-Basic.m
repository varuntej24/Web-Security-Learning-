Vulnerability:
Insecure Direct Object Reference (IDOR)

Type:
Horizontal Privilege Escalation

How I Found It:
The application used a user-controlled id parameter in the account page.

Parameter:
id

Original Value:
wiener

Modified Value:
carlos

Root Cause:
The application failed to verify ownership of the requested resource.

Impact:
Attackers can access sensitive information belonging to other users.

Fix:
Implement server-side authorization and ownership checks before returning account data.

Severity:
High

Lesson Learned:
Changing object identifiers can reveal data belonging to other users if proper authorization checks are missing.
