# DOM XSS in document.write Sink Using location.search Source

## Vulnerability

Cross-Site Scripting (XSS)

## Type

DOM-Based XSS

## Objective

Execute JavaScript through client-side DOM manipulation.

## Discovery

The application used JavaScript to read user-controlled data from `location.search` and write it to the page using `document.write()`.

## Exploitation Steps

1. Inspected the page source.
2. Identified:

```javascript
location.search
```

as the source.

3. Identified:

```javascript
document.write()
```

as the sink.

4. Supplied a payload in the URL parameter:

```html
varun" onload="alert(1)
```

5. The payload was inserted into the DOM.
6. The browser executed the injected JavaScript.
7. An alert box appeared, confirming DOM XSS.

## Root Cause

Client-side JavaScript inserted untrusted data into the DOM without proper sanitization.

## Impact

An attacker could execute arbitrary JavaScript in a victim's browser, leading to session theft, account compromise, or unauthorized actions.

## Remediation

- Avoid using dangerous sinks such as `document.write()`.
- Use safe DOM APIs.
- Sanitize untrusted data before inserting it into the DOM.
- Implement Content Security Policy (CSP).

## Severity

High

## Key Takeaway

DOM XSS occurs when client-side JavaScript processes untrusted input and inserts it into the DOM in an unsafe manner.
