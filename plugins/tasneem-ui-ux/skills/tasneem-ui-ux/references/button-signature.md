# Signature buttons — Tactile Pulse
Candidates: A Soft Capsule (full pill, compact text + optional arrow) expressive; B Soft Block (12–16 radius, clear width, inset visual response) versatile; C Offset Layer (subtle contrasting lower edge, springs back) promotional. Initial recommendation B for utility, A for selected journey CTAs, C experimental; this is provisional and should be calibrated. Do not turn all controls into capsules.
| Variant | Geometry and intent |
|---|---|
| Primary | 48–56 height mobile, 44–48 desktop; 16–24 inline padding; one primary per action group |
| Secondary/outline | Same height, 1px visible border, contrast text; distinguish from primary |
| Tertiary/ghost | 44–48 target; transparent base; visible hover/focus; avoid low contrast |
| Icon/FAB | 44–48 target, FAB 56; icon 20–24, accessible name; FAB only for clear repeated action |
| Full width/sticky | Mobile 48–56, safe area padding, no content occlusion |
| Split/navigation | Separate labeled hit targets, distinct chevron action; directional arrows RTL-aware |
| Social | Real provider labels and brand assets; consistent size; no fake sign-in |
| Destructive | Explicit verb, danger token, confirm only consequential action; avoid color-only meaning |

Common: 14–16 medium text, 8–12 icon gap, min 44x44 preferred, optical alignment, no fixed width that clips translation. Default, hover (lightness or surface), pressed (inner scale .965 and translateY 1px), focus-visible (2px offset ring), disabled (true disabled where appropriate), loading (stable width, busy label, prevent duplicates), selected (aria-pressed or selected as appropriate), success (check + text), error (message and retry). Keep outer hit target fixed. CSS press ~90ms; release ~220ms cubic-bezier(.2,.8,.2,1); optional spring stiffness 420 damping 30 mass .8 as starting values, test overshoot. Keyboard native button activation; don't delay action for animation; disable transforms for reduced motion, keep state cue. Figma: variants state=default/hover/pressed/focus/disabled/loading/success/error; interactive components for visual states, real spring or async logic in code. Demo compares all candidates on one realistic interface.
