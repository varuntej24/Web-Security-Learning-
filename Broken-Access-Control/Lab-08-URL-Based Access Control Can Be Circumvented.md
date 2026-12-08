
Vulnerability:
Broken Access Control

Type:
Vertical Privilege Escalation

Discovery:
Observed that requests were processed differently when using the X-Original-URL header.

Exploitation:
Added X-Original-URL: /admin.
Received administrative functionality.
Modified the header to point to the delete-user endpoint and supplied the username parameter.

Root Cause:
Authorization checks were applied to the visible URL but not to the backend URL specified through X-Original-URL.

Impact:
A normal user could perform administrative actions.

Fix:
Ignore user-controlled URL override headers or enforce authorization on the final processed URL.

Severity:
High

Key Takeaway:
Authorization must be enforced consistently throughout the entire request path.
