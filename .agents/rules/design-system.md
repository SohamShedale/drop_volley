---
trigger: always_on
---

# DropVolley Design System

## 1. Source of Truth

The connected Penpot Design System is the single source of truth for all visual design decisions.

When creating or modifying UI in Penpot:

1. Inspect the existing Design System.
2. Use the requested theme.
3. Use existing Design System tokens wherever they exist.
4. Preserve the existing typography, spacing, radius and visual language.
5. Do not create a parallel visual system inside individual screens.

The Design System defines HOW the product looks.

Individual screen specifications define WHAT the screen contains.

---

## 2. Critical Rule — Use Actual Token References

When a Design System token exists for a property, the token MUST be applied to the actual Penpot layer property.

Do NOT merely copy the token's resolved value.

Example:

If:

`color.primary → #4BE277`

the Penpot layer must use:

`color.primary`

as its actual fill/token binding.

This is correct:

`Fill → color.primary → #4BE277`

This is incorrect:

`Fill → #4BE277`

even if both produce the same visual result.

A matching resolved value without a token binding is considered non-compliant.

---

## 3. Token Binding Has Priority Over Visual Matching

The goal is not only to reproduce the visual appearance of the Design System.

The actual Penpot properties must remain connected to the Design System wherever Penpot supports token binding.

This applies to:

- colors
- typography
- spacing
- dimensions
- sizing
- radius
- stroke width
- borders
- shadows
- blur
- other supported tokenized properties

Do not manually recreate a token's resolved value when the corresponding token exists.

---

## 4. Color Tokens

Use semantic Design System color tokens.

Never manually enter a hex/RGB/RGBA value when an appropriate Design System token exists.

Do not copy resolved colors between themes.

Always use the semantic token belonging to the selected theme.

Example:

Dark:

`color.primary → #4BE277`

Light:

`color.primary → theme-specific value`

Australian Open:

`color.primary → theme-specific value`

The semantic token remains the same while its theme resolution changes.

### Missing Color Token

If a required semantic color does not exist:

1. Check whether an existing semantic token can fulfill the requirement.
2. Do not invent a new color.
3. Do not hardcode a replacement.
4. Do not modify the Design System during a normal screen-design task.
5. Report the missing semantic token if no suitable token exists.

---

## 5. Typography

Use the existing Design System typography tokens.

Typography tokens must be applied directly to text layers when supported.

Do not manually recreate an existing typography token by entering:

- font family
- font size
- font weight
- line height
- letter spacing

Example:

Correct:

`Typography → body-regular`

Incorrect:

`Inter / 13px / Regular / 17px`

when `body-regular` already exists.

The resolved typography values are implementation details of the token.

---

## 6. Spacing and Dimensions

Use Design System spacing and dimension tokens wherever an appropriate token exists.

Examples:

- page margins
- section gaps
- component padding
- row spacing
- vertical spacing
- horizontal spacing
- component dimensions

If a Design System token exists, use the token rather than manually entering its resolved numeric value.

Do not invent a new spacing scale inside a screen.

If a screen-specific dimension genuinely has no corresponding Design System token, do not pretend that an unrelated token represents it. Report the missing token when the value is important to the Design System.

---

## 7. Radius

Use Design System radius tokens wherever available.

Do not manually enter a matching radius value when the corresponding token exists.

The same radius system must be preserved across themes.

Themes should change visual atmosphere, not geometry.

---

## 8. Other Tokenized Properties

Prefer actual Design System token bindings for:

- fills
- strokes
- typography
- spacing
- dimensions
- sizing
- radius
- stroke width
- shadows
- blur
- other supported tokenized properties

Do not recreate token values manually.

---

## 9. Themes

The Design System contains:

- Dark
- Light
- Australian Open
- Roland Garros
- Wimbledon
- US Open

Every screen must use exactly ONE requested theme.

Before creating a screen:

1. Identify the requested theme.
2. Inspect that theme's token resolution.
3. Use the semantic tokens from the Design System.
4. Apply those tokens directly to Penpot properties.
5. Never manually substitute another theme's resolved values.

---

## 10. Theme Consistency

Changing the theme must NOT change:

- font family
- typography hierarchy
- spacing system
- layout principles
- radius system
- component geometry
- information density

unless explicitly requested.

Theme differences should primarily come from semantic token resolution.

For example:

`color.primary`

may resolve differently for:

- Dark
- Light
- Australian Open
- Roland Garros
- Wimbledon
- US Open

The semantic role remains the same.

---

## 11. Components

Existing Design System components are reusable references, not mandatory building blocks.

Use an existing component when it appropriately represents the required UX.

Do not force an existing component into a screen when it does not fit the required UX.

If necessary, compose a new screen-specific structure using the Design System tokens.

When using an existing component:

- preserve its token bindings
- preserve its typography
- preserve its geometry
- do not replace token bindings with raw values

Do not modify existing Design System components during a normal screen-design task.

---

## 12. Component Semantic Consistency

Component names must correspond to their semantic role.

For example:

A component labeled:

`Primary`

must visually use:

`color.primary`

for its primary filled surface.

A component labeled:

`Secondary`

must use:

`color.secondary`

for its semantic secondary treatment.

Do not create a component called "Secondary" while visually filling it with `color.secondary-container` unless the component is explicitly defined as a secondary-container variant.

The name, semantic role and actual token usage must agree.

The same rule applies to:

- Primary
- Secondary
- Tertiary
- Destructive
- Success
- Warning
- Live
- Disabled
- Active
- Featured
- other semantic variants

---

## 13. No Hardcoded Design Values

When an equivalent Design System token exists, do not hardcode:

- colors
- font sizes
- font weights
- line heights
- letter spacing
- spacing
- dimensions
- radius
- borders
- stroke widths
- shadows
- other tokenized values

A screen-specific value is acceptable only when no corresponding Design System token exists and the value is genuinely required by the screen.

Do not create arbitrary values merely for convenience.

---

## 14. No Silent Invention

If the Design System does not contain a required visual rule or token:

1. Search existing tokens first.
2. Check whether another semantic token is appropriate.
3. Do not invent a new token.
4. Do not hardcode a replacement.
5. Do not modify the Design System silently.
6. Report the missing requirement.

---

## 15. Design System Protection

Normal screen-design tasks must NOT modify:

- Design System tokens
- themes
- typography tokens
- spacing tokens
- radius tokens
- existing components
- Design System documentation

unless explicitly requested.

The screen must adapt to the Design System, not modify the Design System to fit the screen.

---

## 16. Penpot Token Binding Verification

A resolved value is NOT proof of token binding.

For representative important layers, inspect the actual Penpot property.

Correct:

`Fill → color.primary → #4BE277`

Incorrect:

`Fill → #4BE277`

The same principle applies to typography and other supported tokenized properties.

If MCP cannot expose or apply an actual token binding for a supported property:

1. Attempt to apply the token correctly.
2. Verify the resulting Penpot property.
3. If binding is still impossible, report the affected property.
4. Do not claim token compliance based only on the matching resolved value.

---

## 17. Design System Compliance

A screen is Design System compliant only when:

- the requested theme is correct
- semantic color tokens are used
- typography tokens are used
- spacing tokens are used where available
- radius tokens are used where available
- other available tokens are used
- semantic component names correspond to their actual tokens
- no unnecessary hardcoded values exist
- actual token bindings are preserved where supported

Visual similarity alone is not sufficient.

---

## 18. Scope

Only modify the requested screen during normal screen-design tasks.

Do not:

- redesign the Design System
- modify unrelated screens
- modify unrelated components
- create unnecessary pages
- create new tokens
- change themes
- change typography
- change spacing
- change radius

unless explicitly requested.