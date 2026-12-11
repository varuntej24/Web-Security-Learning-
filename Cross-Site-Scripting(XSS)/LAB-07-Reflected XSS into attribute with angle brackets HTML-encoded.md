# Reflected XSS into Attribute with Angle Brackets HTML-Encoded

## Lab Overview

**Lab Name:** Reflected XSS into attribute with angle brackets HTML-encoded

**Category:** Cross-Site Scripting (XSS)

**Vulnerability Type:** Reflected XSS

## Objective

The objective of this lab was to exploit a reflected XSS vulnerability where user input was reflected inside an HTML attribute. Although angle brackets (`<` and `>`) were HTML-encoded, it was still possible to escape the attribute context and inject a malicious event handler.

---

## Vulnerability Analysis

The application's search functionality reflected user input into a quoted HTML attribute.

During testing, it was observed that angle brackets were HTML-encoded, preventing direct HTML tag injection. However, quotation marks were not adequately handled, allowing the attacker to break out of the existing attribute value and inject a new event handler.

Example vulnerable flow:

```
User Input → Search Parameter
            ↓
Server Response
            ↓
Reflected Inside HTML Attribute
            ↓
Attribute Breakout
            ↓
Event Handler Injection
            ↓
JavaScript Execution
```

This demonstrates that encoding angle brackets alone is insufficient if other special characters required for the context remain unprotected.

---

## Exploitation Process

1. Submitted a random value into the search box.
2. Captured the request using Burp Suite and sent it to Repeater.
3. Verified that the input was reflected inside a quoted HTML attribute.
4. Observed that angle brackets were HTML-encoded by the application.
5. Determined that the attribute context could still be broken by injecting quotation marks.
6. Injected an event handler into the attribute.
7. Generated the exploit URL and opened it in the browser.
8. Triggered the injected event by interacting with the vulnerable element.
9. JavaScript executed successfully, confirming the reflected XSS vulnerability and solving the lab.

---

## Impact

A successful attacker could:

- Execute arbitrary JavaScript in a victim's browser.
- Steal session identifiers.
- Perform actions on behalf of authenticated users.
- Modify webpage content.
- Conduct phishing attacks.
- Access sensitive information available within the user's session.

---

## Root Cause

The vulnerability existed because:

- User input was reflected into an HTML attribute.
- Only angle brackets were encoded.
- Quotation marks were not properly handled for the attribute context.
- The application failed to perform context-aware output encoding.
- An attacker could inject event handlers that executed JavaScript.

---

## Mitigation

To prevent this vulnerability:

- Apply context-aware output encoding.
- Encode quotation marks when rendering data inside attributes.
- Validate and sanitize user input.
- Use secure templating frameworks that automatically escape output.
- Implement Content Security Policy (CSP).
- Avoid dynamically inserting untrusted data into HTML attributes.

---

## Key Learning

This lab demonstrates that HTML encoding angle brackets alone does not fully prevent XSS. When user input is placed inside HTML attributes, attackers may exploit other special characters such as quotation marks to break out of the existing context and inject malicious event handlers. Proper
