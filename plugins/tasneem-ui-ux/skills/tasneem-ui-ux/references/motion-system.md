# Motion and interaction DNA
Every movement must answer: what changed, where did it go, what can the user do next? One focal choreography at a time. Levels: Essential (forms, health, finance, dense dashboard): 90–180ms state feedback, restrained reveal; Expressive (education, commerce): 120–350ms transitions, stagger 30–50ms, one focal gesture; Immersive (portfolio, landing): 180–600ms storytelling, bounded 3D/parallax only when useful. Never make interaction wait for a decorative animation; loading/splash must reflect actual readiness. No scroll hijacking, no required hover or drag.
Default tokens: press 90ms; feedback 150ms; state 220ms; screen 320ms; story 480ms; distance 4/8/16/24px; scale .965 press / 1.015 hover max; rotation ±3–5deg; stagger 40ms (cap total sequence ~250ms); enter cubic-bezier(.2,.8,.2,1), exit (.4,0,1,1); spring stiffness 420 damping 30 mass .8, target overshoot <=2% after tuning. These are starting values, not measured guarantees.
| Interaction | Choreography | Reduced-motion alternative |
|---|---|---|
| Press | compress inner surface, release to resting state; immediate action | color or border feedback |
| Screen/shared element | fade/slide 8–16px, align origin/destination, preserve navigation context | instant change or short fade |
| Splash/onboarding | logo reveal if assets ready; skip/back/next and swipe with progress; don't add fake load | static logo, direct screens |
| Cards/hover | 1–2px lift or small tilt only for interactive objects, pointer-fine only | border/focus cue |
| Scroll/stagger | once-only progressive entry; visible fallback when JS fails | all content visible |
| Cursor/magnetic/parallax | optional decorative layer, never move target under pointer, disable touch/reduced | static layer |
| Loading/success/error | stable size, actual progress if known; success check and text; error stays readable | static status |
| Gesture | direct manipulation, threshold and cancellation, alternative buttons | buttons and instant change |
Figma Smart Animate: matched layer names/structure and variants, simulate transitions; not actual scroll observers, physics, device sensors or async logic. CSS for press/hover/simple transitions; Motion for React for layout/springs; GSAP for complex timelines; Lottie/Rive for authored assets; Three.js only when 3D materially helps, with fallback and asset/performance budget. Animate transform/opacity, avoid layout thrash; pause offscreen loops; prefer reduced-motion media query and user controls for persistent animation. Verify keyboard, touch, 60fps target where practical, low-powered device and no layout shift; report untested.
