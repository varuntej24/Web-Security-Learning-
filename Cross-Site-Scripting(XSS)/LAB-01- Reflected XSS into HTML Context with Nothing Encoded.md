# Reflected XSS into HTML Context with Nothing Encoded

## Vulnerability

Cross-Site Scripting (XSS)

## Type

Reflected XSS

## Objective

Execute arbitrary JavaScript in the browser by exploiting reflected user input.

## Discovery

The search functionality reflected user input directly into the HTML response without any encoding.

## Exploitation Steps

1. Opened the search feature.
2. Submitted the payload:

```html
<script>alert(1)</script>
```

3. Observed that the payload was reflected in the response.
4. The browser interpreted the script tag and executed the JavaScript.
5. An alert box appeared, confirming XSS.

## Root Cause

User input was inserted into the HTML response without output encoding.

## Impact

An attacker could execute JavaScript in a victim's browser, leading to session theft, account compromise, or unauthorized actions.

## Remediation

- Perform context-aware output encoding.
- Validate and sanitize user input.
- Implement Content Security Policy (CSP).

## Severity

High

## Key Takeaway

Reflected XSS occurs when untrusted input is immediately reflected into an HTML response and executed by the browser.
