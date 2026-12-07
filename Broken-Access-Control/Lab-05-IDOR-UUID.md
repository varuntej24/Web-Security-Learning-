
Vulnerability:
Insecure Direct Object Reference (IDOR)

Type:
Horizontal Privilege Escalation

How I Found It:
Observed my own UUID on the account page.
Viewed Carlos's blog post and intercepted requests in Burp Suite.
Discovered Carlos's UUID and replaced my UUID with his.

Parameter:
id

Root Cause:
Application failed to verify ownership of the requested account resource.

Impact:
Attackers can access sensitive information belonging to other users.

Fix:
Implement server-side object ownership checks before returning account data.

Severity:
High

Lesson Learned:
UUIDs improve unpredictability but do not provide authorization.
