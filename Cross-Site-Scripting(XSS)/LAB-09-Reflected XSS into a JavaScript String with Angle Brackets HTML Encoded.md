# Reflected XSS into a JavaScript String with Angle Brackets HTML Encoded

## Lab Overview

**Lab Name:** Reflected XSS into a JavaScript string with angle brackets HTML encoded

**Category:** Cross-Site Scripting (XSS)

**Vulnerability Type:** Reflected XSS

## Objective

The objective of this lab was to exploit a Reflected Cross-Site Scripting (XSS) vulnerability where user input was reflected inside a JavaScript string. Although angle brackets were HTML-encoded, it was still possible to break out of the JavaScript context and execute arbitrary JavaScript code.

---

## Vulnerability Analysis

The application's search functionality reflected user input directly into a JavaScript string within the page source.

During testing, it was observed that special HTML characters such as angle brackets (`<` and `>`) were encoded. However, the application failed to properly escape user input for the JavaScript context.

Because the input was embedded inside a JavaScript string, an attacker could terminate the existing string and inject JavaScript code that would execute when the page loaded.

### Vulnerable Flow

```
User Input
     ↓
Search Request
     ↓
Server Response
     ↓
JavaScript String
     ↓
String Breakout
     ↓
JavaScript Execution
```

This demonstrates that encoding HTML characters alone is insufficient when user input is placed inside JavaScript code.

---

## Exploitation Process

1. Submitted a random value through the search functionality.
2. Intercepted the request using Burp Suite and sent it to Repeater.
3. Examined the response and observed that the input was reflected inside a JavaScript string.
4. Confirmed that angle brackets were HTML-encoded.
5. Identified that the JavaScript string context could still be manipulated.
6. Injected input that broke out of the existing JavaScript string.
7. Inserted JavaScript code into the script context.
8. Loaded the generated URL in the browser.
9. The injected JavaScript executed automatically when the page loaded, solving the lab.

---

## Impact

Successful exploitation could allow an attacker to:

- Execute arbitrary JavaScript in a victim's browser.
- Steal session identifiers.
- Access sensitive application data.
- Perform actions as the authenticated user.
- Modify webpage content.
- Launch phishing and social engineering attacks.

---

## Root Cause

The vulnerability existed because:

- User input was reflected into a JavaScript string.
- Input was not properly escaped for JavaScript context.
- The application relied on HTML encoding alone.
- User-controlled data was embedded directly into executable script code.

---

## Mitigation

To prevent this vulnerability:

- Apply JavaScript-specific output encoding.
- Avoid embedding user input directly inside JavaScript code.
- Use secure APIs such as `textContent` instead of dynamic script generation.
- Validate and sanitize user-controlled input.
- Implement Content Security Policy (CSP).
- Separate data from executable code wherever possible.

---

## Key Learning

This lab demonstrates that XSS vulnerabilities can occur inside JavaScript contexts even when HTML encoding is applied. Defenses must match the output context. When input is placed inside a JavaScript string, JavaScript escaping is required rather than relying solely on HTML encoding.

---

## Interview Question

### Q: Why didn't HTML encoding of angle brackets prevent this XSS vulnerability?

**Answer:**

HTML encoding protects against HTML tag injection, but it does not secure data placed inside a JavaScript string. Because the input was reflected within JavaScript code, an attacker could break out of the string and inject executable JavaScript. Proper JavaScript context encoding was required to prevent the attack.

---

## Quick Revision

**Source:** Search parameter

**Sink:** JavaScript string

**XSS Type:** Reflected XSS

**Execution Method:** Breaking out of the JavaScript string

**Root Cause:** Missing JavaScript context escaping

**Why It Worked:** User input was inserted directly into executable JavaScript code

**Fix:** JavaScript-specific output encoding and secure handling of user input

---

## Interview One-Liner

**"This was a Reflected XSS where user input was embedded inside a JavaScript string. Although angle brackets were HTML-encoded, improper JavaScript escaping allowed execution by breaking out of the string context."**

---

#PenetrationTesting
#BugBounty
#WebApplicationSecurity
