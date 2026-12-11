# DOM XSS in jQuery Anchor href Attribute Sink Using location.search Source

## Vulnerability

Cross-Site Scripting (XSS)

## Type

DOM-Based XSS

## Objective

Execute JavaScript through a DOM-based vulnerability by controlling an anchor tag's href attribute.

## Discovery

The application used the URL parameter `returnPath` and inserted its value into an anchor element's `href` attribute.

Upon inspecting the page source, user-controlled input was found inside the anchor tag.

## Source

```javascript
location.search
```

The application obtained attacker-controlled data from the URL query string.

## Sink

```html
href=""
```

The user-controlled value was inserted into the anchor's href attribute.

## Exploitation Steps

1. Navigated to the Submit Feedback page.

2. Modified the URL parameter:

```text
returnPath=/random123
```

3. Inspected the page and confirmed that the value was reflected inside:

```html
<a href="/random123">
```

4. Replaced the parameter value with:

```text
javascript:alert(document.cookie)
```

5. The application's HTML became:

```html
<a href="javascript:alert(document.cookie)">
```

6. Clicking the link executed JavaScript.

7. The alert box appeared, confirming successful DOM-based XSS.

## Root Cause

User-controlled data was inserted directly into an anchor tag's href attribute without proper validation or sanitization.

## Impact

An attacker could execute arbitrary JavaScript in a victim's browser, leading to:

- Session theft
- Account compromise
- Unauthorized actions
- Sensitive data exposure

## Remediation

- Validate URL schemes before assigning values to href attributes.
- Reject dangerous protocols such as:

```text
javascript:
data:
vbscript:
```

- Use safe DOM APIs.
- Sanitize untrusted input.
- Implement Content Security Policy (CSP).

## Severity

High

## Key Takeaway

DOM XSS can occur when attacker-controlled data reaches dangerous DOM sinks such as href attributes. Executing JavaScript does not always require script tags; dangerous URL schemes such as `javascript:` can also lead to code execution.
