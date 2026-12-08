Vulnerability:
Broken Access Control

Type:
Vertical Privilege Escalation

Discovery:
A multi-step administrative workflow was identified.

Exploitation:
Captured the final confirmation request.
Replayed it with a normal user's session.
The action was successfully executed.

Root Cause:
Authorization checks were missing on the final step of the workflow.

Impact:
Normal users could execute administrative actions.

Fix:
Perform authorization checks on every workflow step, especially the final action endpoint.

Severity:
High

Key Takeaway:
Never assume users reached an endpoint through an authorized workflow.
