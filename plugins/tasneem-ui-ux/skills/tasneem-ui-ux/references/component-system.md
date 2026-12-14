# Component system
Common contract: semantic name, slot anatomy, role/size/state variants, token references, layout and RTL, keyboard, focus, error/loading/empty and long-content tests. Buttons: see button-signature.md. Default interactive targets 44–48 preferred, controls 48 mobile, 40–48 desktop; label 14–16, 8 gap, 12–16 padding. Use native elements first.
| Family | Anatomy and behavior |
|---|---|
| Input/search | Persistent label, input, optional prefix/suffix, helper/error; 48 height, error linked via aria-describedby, search clear button labeled; no placeholder-only labels |
| Select/dropdown | Native select or accessible combobox; selected text, arrow, list, keyboard navigation, escape and focus restore |
| Checkbox/radio/toggle | 20–24 mark within 44 target, explicit label, checked/unchecked/mixed or on/off; use radio for exclusive, switch for immediate setting |
| Tabs/chips/filters | Tabs for peer panels with keyboard/aria, chips for filters with remove label; wrap/scroll without hiding active state; explicit clear filters |
| Navigation/sidebar/bottom nav | Current location, readable labels, stable placement; responsive collapse; preserve focus and safe area |
| Cards | Title, meaningful visual or status, metadata, clear action; avoid nested interactive card links; choose editorial, credit, stacked, horizontal, progress or plain list based on content |
| Tables/pagination | Semantic headers, row actions, labeled sort, filtering, empty/error states, page count and current page; no fake data; responsive scroll only where necessary |
| Modal/bottom sheet | Heading, close, primary action, escape, focus trap/restore; sheet supports non-gesture alternative; avoid destructive dismissal |
| Tooltip/toast | Tooltip supplemental, focus + hover; toast noncritical status with aria-live, no essential info that disappears; dismiss where appropriate |
| Loading/skeleton | Reserve layout, aria-busy, status text, reduced-motion static skeleton; no endless wait without recovery |
| Empty/error/success/offline | Specific explanation, next action/retry, persistent critical status, avoid fake success |

Use component properties, variants and tokens in Figma; state-driven React components and native semantics in code. Test all states that apply, not fictional states on every component. Keep content and visuals separate from hit targets. For dense interfaces prefer direct rows and labels over extra rounded containers.
