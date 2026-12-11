# Stored XSS into Anchor href Attribute with Double Quotes HTML-Encoded

## Lab Overview

**Lab Name:** Stored XSS into anchor href attribute with double quotes HTML-encoded

**Category:** Cross-Site Scripting (XSS)

**Vulnerability Type:** Stored XSS

## Objective

The objective of this lab was to exploit a Stored Cross-Site Scripting (XSS) vulnerability by injecting a malicious JavaScript URL into a website field that was later rendered inside an anchor (`href`) attribute.

---

## Vulnerability Analysis

The application allowed users to submit comments containing a website URL. This value was then stored by the server and displayed to every user viewing the blog post.

During testing, it was observed that the supplied website value was reflected inside an anchor (`href`) attribute.

Although double quotes were HTML-encoded, the application failed to validate the URL scheme being used. As a result, a JavaScript URI could be stored and executed when a user clicked the generated link.

### Vulnerable Flow

```
User Input (Website Field)
            ↓
Stored by Server
            ↓
Rendered inside href Attribute
            ↓
User Clicks Link
            ↓
JavaScript Execution
```

This vulnerability demonstrates that output encoding alone is not sufficient if dangerous protocols such as `javascript:` are allowed.

---

## Exploitation Process

1. Submitted a test comment with a random value in the Website field.
2. Intercepted the request using Burp Suite and sent it to Repeater.
3. Loaded the blog post again and intercepted the response.
4. Verified that the website value was reflected inside an anchor (`href`) attribute.
5. Confirmed that the application stored the supplied value without proper protocol validation.
6. Repeated the comment submission using a malicious JavaScript URL.
7. Published the comment containing the malicious link.
8. Viewed the blog post and interacted with the generated hyperlink.
9. JavaScript executed in the browser, confirming the Stored XSS vulnerability and solving the lab.

---

## Impact

A successful Stored XSS attack can allow an attacker to:

- Execute arbitrary JavaScript in victims' browsers.
- Steal session tokens and authentication data.
- Perform actions as logged-in users.
- Modify webpage content.
- Deliver phishing attacks.
- Compromise multiple users who visit the affected page.

Unlike Reflected XSS, Stored XSS persists on the server and affects every user who accesses the vulnerable content.

---

## Root Cause

The vulnerability existed because:

- User-supplied input was stored without proper validation.
- The application trusted user-controlled URLs.
- Dangerous URL schemes were not restricted.
- The value was rendered inside an anchor (`href`) attribute.
- Only HTML encoding was applied, which did not prevent execution of JavaScript URLs.

---

## Mitigation

To prevent this vulnerability:

- Validate URL schemes before storing user input.
- Allow only safe protocols such as:
  - `https://`
  - `http://`
- Reject dangerous schemes such as:
  - `javascript:`
  - `data:`
  - `vbscript:`
- Apply context-aware output encoding.
- Implement Content Security Policy (CSP).
- Sanitize and validate all user-generated content.

---

## Key Learning

This lab demonstrates that XSS vulnerabilities are not limited to HTML tags or event handlers. Even when quotation marks are encoded, dangerous URI schemes inside an anchor's `href` attribute can lead to JavaScript execution. Proper URL validation is essential when accepting user-generated links.

---

## Interview Question

### Q: Why did HTML encoding fail to prevent this Stored XSS attack?

**Answer:**

HTML encoding protected the attribute structure from being broken, but it did not prevent the browser from interpreting a dangerous URL scheme. Because the application allowed a JavaScript URI inside the `href` attribute, the browser executed JavaScript when the link was clicked, leading to Stored XSS.

---

## Quick Revision

**Source:** Website field in comment form

**Sink:** Anchor (`href`) attribute

**XSS Type:** Stored XSS

**Execution Method:** User clicks malicious hyperlink

**Root Cause:** Missing URL protocol validation

**Why It Worked:** Dangerous JavaScript URI was
