# Stored XSS into HTML Context with Nothing Encoded

## Vulnerability

Cross-Site Scripting (XSS)

## Type

Stored XSS

## Objective

Execute arbitrary JavaScript by storing a malicious payload in the application.

## Discovery

The comment functionality accepted user input and displayed it without output encoding.

## Exploitation Steps

1. Navigated to the blog post comment section.
2. Submitted the payload:

```html
<script>alert(1)</script>
```

3. Posted the comment.
4. Reloaded the page.
5. The application displayed the stored payload.
6. The browser interpreted the script tag and executed the JavaScript.
7. An alert box appeared, confirming Stored XSS.

## Root Cause

User-supplied content was stored and rendered without proper output encoding.

## Impact

An attacker could execute JavaScript in the browsers of all users who view the affected page, leading to account compromise, session theft, and unauthorized actions.

## Remediation

- Perform context-aware output encoding.
- Sanitize user input.
- Use Content Security Policy (CSP).
- Validate user-generated content before rendering.

## Severity

High

## Key Takeaway

Stored XSS is more dangerous than Reflected XSS because the malicious payload is saved by the application and automatically executes for every user who views the affected content.
