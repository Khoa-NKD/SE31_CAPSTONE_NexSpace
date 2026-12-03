# React Bits integration

Source: David Haz / React Bits, pinned revision `701a8acc34f718b305d1ff0cc7d4700df0e1f1c9`.
https://github.com/DavidHDev/react-bits/tree/701a8acc34f718b305d1ff0cc7d4700df0e1f1c9

License: MIT + Commons Clause; see LICENSE.md. Components are used as part of NexSpace, not sold as a standalone component library.

Vendored effects: ElectricLogo, BlurText, SpotlightCard, GridMotion, Orb, GridScan, HoldButton, CodeSlots, SwipeToast, Counter, CardSwap and MetaBalls. Native upstream rendering is retained. The existing Motion runtime and the approved OGL dependency are used.

NexSpace adaptations:
- BlurText uses a span root to fit a semantic h1.
- CodeSlots and SwipeToast use the application's shared Hugeicons adapters.
- CardSwap has no default demonstration items or remote sample-document images.
- Decorative wrappers defer rendering until visible, disable effects for reduced motion and preserve static content without WebGL.
- The landing hero adapts the native GridScan shader with glazed tile surfaces, scan reflections and soft area-light spill aligned with luminous hero content across the floor, walls and ceiling. The camera is fixed, pointer effects are disabled and render resolution is capped at 1.5x. The PBR furniture renderer and model preloads are disconnected from the landing page. The hero starts eagerly while other decorative effects remain deferred.
- Document CardSwap is manual, not autoplay; local object URLs are released on change/unmount.
- The landing passage advances the native GridScan camera along its depth axis using the existing Motion scroll value. The single featured-workspace section reveals in place after camera arrival, then resumes normal document scrolling; measured overflow preserves taller lists. Scrolling backward reverses that sequence. Reduced motion and viewports that cannot fit the hero retain normal page flow.
- Sonner remains the application's notification engine. SwipeToast's visual/gesture pattern is adapted in ui/sonner.tsx and toast-motion.css to preserve existing promise, queue, callback and timer behavior. Its standalone reference is not used to replace Sonner's lifecycle.
