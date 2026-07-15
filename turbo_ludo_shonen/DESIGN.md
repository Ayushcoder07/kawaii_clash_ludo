---
name: Turbo Ludo Shonen
colors:
  surface: '#fcf8f9'
  surface-dim: '#dcd9da'
  surface-bright: '#fcf8f9'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f6f3f4'
  surface-container: '#f0edee'
  surface-container-high: '#eae7e8'
  surface-container-highest: '#e5e2e3'
  on-surface: '#1b1b1c'
  on-surface-variant: '#5d3f3d'
  inverse-surface: '#303031'
  inverse-on-surface: '#f3f0f1'
  outline: '#916f6b'
  outline-variant: '#e6bdb9'
  surface-tint: '#c00019'
  primary: '#bb0018'
  on-primary: '#ffffff'
  primary-container: '#e1262c'
  on-primary-container: '#fffbff'
  inverse-primary: '#ffb3ad'
  secondary: '#0059b9'
  on-secondary: '#ffffff'
  secondary-container: '#1171e4'
  on-secondary-container: '#fefcff'
  tertiary: '#006a35'
  on-tertiary: '#ffffff'
  tertiary-container: '#008645'
  on-tertiary-container: '#f6fff4'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#ffdad6'
  primary-fixed-dim: '#ffb3ad'
  on-primary-fixed: '#410003'
  on-primary-fixed-variant: '#930010'
  secondary-fixed: '#d7e2ff'
  secondary-fixed-dim: '#acc7ff'
  on-secondary-fixed: '#001a40'
  on-secondary-fixed-variant: '#004491'
  tertiary-fixed: '#6bfe9c'
  tertiary-fixed-dim: '#4ae183'
  on-tertiary-fixed: '#00210c'
  on-tertiary-fixed-variant: '#005228'
  background: '#fcf8f9'
  on-background: '#1b1b1c'
  surface-variant: '#e5e2e3'
typography:
  headline-xl:
    fontFamily: Anybody
    fontSize: 48px
    fontWeight: '900'
    lineHeight: '1.1'
    letterSpacing: -0.04em
  headline-lg:
    fontFamily: Anybody
    fontSize: 32px
    fontWeight: '800'
    lineHeight: '1.2'
  headline-lg-mobile:
    fontFamily: Anybody
    fontSize: 24px
    fontWeight: '800'
    lineHeight: '1.2'
  body-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 16px
    fontWeight: '500'
    lineHeight: '1.5'
  label-bold:
    fontFamily: Space Grotesk
    fontSize: 14px
    fontWeight: '700'
    lineHeight: '1.2'
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  unit: 8px
  gutter: 16px
  margin-mobile: 20px
  margin-desktop: 40px
---

## Brand & Style

This design system captures the high-octane energy of a Shonen battle manga blended with the approachable charm of Kawaii aesthetics. The brand personality is competitive yet friendly, evoking an emotional response of excitement, nostalgia, and "power-up" motivation.

The visual style is a **Cel-Shaded Hybrid**. It utilizes thick, expressive line work and flat color blocks characteristic of traditional animation. Heavy "impact" borders, speed lines, and halftone patterns are used to emphasize action. The interface feels tactile and physical, as if the UI elements were cut directly from a high-quality collectible trading card or an arcade cabinet.

Key principles include:
- **Kinetic Energy:** Every element should look ready to burst or move.
- **Vibrant Clarity:** High-contrast backgrounds ensure the "Kawaii" character art and "Shonen" bold strokes pop.
- **Playful Professionalism:** While the theme is whimsical, the execution is disciplined with tight grids and consistent weighting.

## Colors

The palette is driven by the four traditional Ludo quadrants, reimagined through a vivid anime lens. 
- **Primary (Red):** "Spirit Crimson" – Used for the first player and aggressive UI actions.
- **Secondary (Blue):** "Azure Bolt" – Used for the second player and informational UI.
- **Tertiary (Green):** "Jade Burst" – Used for the third player and success states.
- **Quaternary (Yellow):** "Thunder Gold" – Used for the fourth player and highlighting premium elements.

**Neutral/Outline:** "Manga Black" (#1A1A1B) is used for all structural borders, text, and cel-shading shadows to provide that signature comic-book look. 
**Backgrounds:** Use a crisp white or very light grey for main surfaces to keep the "vibrant" feel without overwhelming the eyes.

## Typography

Typography functions as a visual exclamation point. 
- **Headlines:** Uses **Anybody** in extra-bold and black weights. It should be styled with a slight skew (italicized) to suggest motion and often features a 2px-4px black stroke for maximum "Shonen" impact.
- **Body:** **Plus Jakarta Sans** provides a "Kawaii" softness to the reading experience, ensuring game rules and chat logs are legible and friendly.
- **System/Labels:** **Space Grotesk** is used for technical data (scores, timers, coordinates) to lean into the sci-fi/tech tropes often found in modern anime.

## Layout & Spacing

The layout follows a **Fluid Grid** model with a rigid 8px baseline. Because the game is centered on a square board, the UI uses "Safe Zones" at the top and bottom of the screen for character portraits and action buttons.

- **The Board:** Occupies the central square, scaling to the minimum dimension of the viewport.
- **Guttering:** 16px between UI panels to allow the background patterns (like halftones) to peek through.
- **Responsive Behavior:** On mobile, UI elements stack vertically above and below the board. On tablet/desktop, player information and chat move to the sides of the board, forming a 3-column layout.

## Elevation & Depth

This design system rejects realistic shadows in favor of **Graphic Depth**.
- **Cel-Shading:** Instead of blurs, use hard-edged, offset black fills (usually 4px down and 4px right) to create a "lifted" effect.
- **Impact Borders:** Every interactive container must have a minimum 2px solid black border.
- **Halftone Overlays:** Use a subtle 10% opacity dot pattern on the primary background to add texture without cluttering the interface.
- **Inner Glows:** Use a faint, solid-colored inner border (1px) on buttons to simulate a "glowing energy" effect.

## Shapes

The shape language is a "Friendly-Aggressive" mix. 
- **Core Elements:** Use a 0.5rem (8px) radius to maintain the "Kawaii" softness.
- **Action Elements:** Buttons and "Power-up" indicators may use a slightly larger radius or even pill-shapes to signify they are touch-friendly.
- **Visual Flairs:** Decorative elements (speech bubbles, "KO" banners) should use sharp, angular protrusions or "burst" shapes to contrast with the rounded UI.

## Components

**Buttons:** 
High-contrast fills with 4px black bottom-borders (hard shadows). On press, the button should translate 2px down to simulate a mechanical click. Text is always uppercase **Anybody**.

**Cards & Containers:**
White or light-tinted backgrounds with a heavy 3px black stroke. Use a "Title Ribbon" at the top—a solid color block with the container's name—overlapping the top border.

**Chips & Badges:**
Small pill-shaped markers with bright fills and thin black outlines. Used for player status (e.g., "YOUR TURN") or character levels.

**Input Fields:**
Soft rounded corners with a thick 2px border that turns into the player's primary color when focused. Use a monospace font (**Space Grotesk**) for text entry.

**Ludo Pieces (Tokens):**
Circular with a thick black outline. The center should feature a stylized "Kawaii" mascot icon or a Shonen-style Kanji/symbol representing the player.

**Action Icons:**
Thick-stroke illustrations (e.g., a flaming die, a lightning bolt for speed) that use the same cel-shaded style as the UI components.