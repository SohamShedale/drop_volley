---
trigger: always_on
---

# Penpot Screen Design Rules

## 1. Purpose

This file defines HOW a product screen must be designed inside Penpot.

The Design System defines the visual language.

The screen specification defines the required UX and content.

The user's prompt defines the immediate task.

Use all three together.

---

## 2. Before Designing

Before creating a screen:

1. Inspect the connected Penpot Design System.
2. Identify the requested theme.
3. Inspect the semantic color tokens.
4. Inspect typography tokens.
5. Inspect spacing and dimension tokens.
6. Inspect radius tokens.
7. Inspect relevant existing components.
8. Inspect nearby screens when useful.
9. Understand all required sections and content from the screen specification/user prompt.

Do not begin by creating arbitrary rectangles and styling them afterward.

---

## 3. Screen Prompt Defines WHAT

The user's prompt or screen specification defines:

- screen purpose
- required sections
- required controls
- required content
- required navigation
- required interactions
- required states
- important UX rules

The Design System defines HOW those requirements should visually appear.

The user does NOT need to provide:

- hex colors
- font sizes
- font weights
- spacing values
- radius values
- typography values

Resolve those from the Design System.

---

## 4. Token Application

For every tokenized visual property:

1. Identify the correct semantic token.
2. Apply the actual Design System token to the Penpot property.
3. Do not manually enter the token's resolved value.
4. Verify the binding after creation.

Example:

Correct:

`Fill → color.primary → #4BE277`

Incorrect:

`Fill → #4BE277`

A matching hex value without a token binding is not sufficient.

---

## 5. Typography

When a typography token exists:

1. Apply the typography token directly.
2. Do not recreate it manually.
3. Verify the token remains attached.

Do not manually specify font family, size, weight, line height or letter spacing when an equivalent typography token exists.

---

## 6. Layout Tokens

Use actual Design System tokens for:

- padding
- gaps
- margins
- spacing
- dimensions
- sizing
- radius
- other tokenized layout properties

Do not manually enter equivalent values when a Design System token exists.

---

## 7. Theme

Use exactly the theme requested by the user.

Never mix themes.

Do not copy a color from another theme.

Use the semantic token and allow the active theme to resolve it.

Example:

Do:

`color.primary`

Do not do:

`#4BE277`

because that happens to be Dark Theme's primary value.

---

## 8. Components

Existing components may be reused when appropriate.

Do not force an unsuitable existing component into the screen.

If a component is used:

- preserve its token bindings
- preserve its semantic role
- preserve its typography
- preserve its geometry

If a new screen-specific composition is required, construct it using the Design System tokens.

Do not modify the global Design System components during a normal screen-design task.

---

## 9. Semantic Component Rules

The component's displayed semantic name must match its actual visual token.

For example:

`Primary Button`

must use:

`color.primary`

for its primary fill.

`Secondary Button`

must use:

`color.secondary`

for its semantic secondary fill.

Do not label a button "Secondary" while using an unrelated token.

If a container variant intentionally uses:

`color.secondary-container`

its semantic name should make that distinction clear.

---

## 10. Production UI Requirement

Always create the final production UI directly.

Do NOT create:

- wireframes
- skeleton screens
- placeholder layouts
- empty containers
- generic rectangles
- token demonstration blocks

unless explicitly requested.

Every major visual container must have a clear UX purpose.

Every requested UI element must contain its actual content.

Examples:

Incorrect:

```text
[dark rectangle]
[dark rectangle]
[dark rectangle]