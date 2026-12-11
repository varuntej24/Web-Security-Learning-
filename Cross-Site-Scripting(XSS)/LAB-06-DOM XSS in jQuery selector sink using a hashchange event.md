# DOM XSS in jQuery Selector Sink Using a hashchange Event

## Lab Overview

**Lab Name:** DOM XSS in jQuery selector sink using a hashchange event

**Category:** Cross-Site Scripting (XSS)

**Vulnerability Type:** DOM-Based XSS

## Objective

The objective of this lab was to exploit a DOM-based Cross-Site Scripting (XSS) vulnerability caused by insecure handling of user-controlled data from the URL fragment (`location.hash`) within client-side JavaScript code.

---

## Vulnerability Analysis

The application used JavaScript that read data from the URL hash and passed it into a jQuery selector sink. Because the input was not properly validated or sanitized, an attacker could control the value and inject malicious HTML/JavaScript.

The vulnerable flow was:

URL Fragment (#) → JavaScript → jQuery Selector Sink → DOM Execution

Unlike reflected XSS, the payload never passes through the server. The vulnerability exists entirely within the browser's Document Object Model (DOM).

---

## Exploitation Process

1. Inspected the page source and client-side JavaScript using browser DevTools.
2. Identified that the application used `location.hash` as a source of user-controlled input.
3. Observed that the hash value was passed into a jQuery selector sink without proper sanitization.
4. Opened the exploit server provided by the lab.
5. Crafted an exploit that supplied a malicious value through the URL fragment.
6. Triggered a `hashchange` event to force the vulnerable JavaScript code to process the attacker-controlled input.
7. The payload executed successfully in the victim's browser, solving the lab.

---

## Impact

Successful exploitation of DOM XSS can allow an attacker to:

- Execute arbitrary JavaScript in a victim's browser.
- Steal session tokens and sensitive information.
- Perform actions on behalf of the victim.
- Modify webpage content.
- Conduct phishing attacks.
- Access data available within the application's context.

---

## Root Cause

The vulnerability occurred because:

- User input from `location.hash` was trusted.
- The input was processed by client-side JavaScript.
- Untrusted data was passed into a jQuery selector sink.
- No input validation or output encoding was applied before updating the DOM.

---

## Mitigation

To prevent DOM XSS vulnerabilities:

- Never trust data from URL fragments, query parameters, or other user-controlled sources.
- Validate and sanitize all client-side input.
- Avoid using dangerous DOM sinks with untrusted data.
- Use safe DOM manipulation methods.
- Implement Content Security Policy (CSP).
- Apply context-appropriate output encoding.

---

## Key Learning

This lab demonstrated how DOM-based XSS vulnerabilities can occur entirely on the client side. Even when the server is not involved, attacker-controlled input from the URL can lead to JavaScript execution if unsafe DOM sinks are used. Understanding the flow from source (`location.hash`) to sink (jQuery selector) is critical for identifying and preventing DOM XSS vulnerabilities.

---

## Interview Question

### Q: What is the difference between Reflected XSS and DOM XSS?

**Answer:**

Reflected XSS occurs when malicious input is processed by the server and reflected back in the HTTP response, causing script execution in the browser.

DOM XSS occurs entirely on the client side. JavaScript reads attacker-controlled data from a source such as `location.hash` and updates the DOM using an unsafe sink, leading to script execution without server-side reflection.
