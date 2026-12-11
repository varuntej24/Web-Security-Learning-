# DOM XSS in innerHTML Sink Using location.search Source

## Vulnerability

Cross-Site Scripting (XSS)

## Type

DOM-Based XSS

## Objective

Exploit DOM manipulation to execute JavaScript in the browser.

## Discovery

The application read data from `location.search` and inserted it into the DOM using `innerHTML`.

## Source

```javascript
location.search
```

## Sink

```javascript
innerHTML
```

## Exploitation Steps

1. Identified that the application used user-controlled data from the URL.
2. Observed that the value was written into the page using `innerHTML`.
3. Injected the following payload:

```html
<img src="0" onerror="alert()">
```

4. The browser attempted to load the image.
5. The image failed to load.
6. The `onerror` event executed JavaScript.
7. An alert box appeared, confirming DOM XSS.

## Root Cause

Untrusted user input was inserted into the DOM using `innerHTML` without sanitization.

## Impact

An attacker could execute arbitrary JavaScript in a victim's browser, leading to session theft, account compromise, or unauthorized actions.

## Remediation

- Avoid using `innerHTML` with untrusted data.
- Use safer APIs such as `textContent`.
- Sanitize user-controlled input.
- Implement Content Security Policy (CSP).

## Severity

High

## Key Takeaway

DOM XSS occurs when attacker-controlled data from a source reaches a dangerous sink without proper sanitization.
