# ProZSphere UI Kit Design Specification

## Project Overview
- **Project Title:** ProZSphere UI Kit
- **Project ID:** 15795626434899125666
- **Created At:** 2026-05-04T13:59:13.320234Z
- **Device Type:** MOBILE

## Design Strategy: ProZSphere Core
The design system is built on the pillars of efficiency, reliability, and high-end service. It targets busy professionals and homeowners who value their time and require vetted expertise. The aesthetic sits at the intersection of **Corporate / Modern** and **Minimalism**, stripping away unnecessary decorative elements to focus on clarity and task completion.

The visual language balances the authority of deep purple with the approachability of soft lavender and ample whitespace. Every interaction is designed to feel intentional and premium, evoking a sense of "problem solved" from the first tap.

---

## 🎨 Color Palette

### Primary Colors
- **Primary:** `#5100BD`
- **Primary Container:** `#6B21E8`
- **On Primary:** `#FFFFFF`
- **On Primary Container:** `#DAC8FF`

### Secondary Colors
- **Secondary:** `#625595`
- **Secondary Container:** `#C6B7FF`
- **On Secondary:** `#FFFFFF`
- **On Secondary Container:** `#524584`

### Surfaces & Backgrounds
- **Background:** `#F9F9F9`
- **Surface:** `#F9F9F9`
- **Surface Variant:** `#E2E2E2`
- **Surface Bright:** `#F9F9F9`
- **Surface Dim:** `#DADADA`
- **Surface Container Lowest:** `#FFFFFF`
- **Surface Container Low:** `#F3F3F3`
- **Surface Container:** `#EEEEEE`
- **Surface Container High:** `#E8E8E8`
- **Surface Container Highest:** `#E2E2E2`

### Other Colors
- **Error:** `#BA1A1A`
- **Outline:** `#7B7487`
- **Outline Variant:** `#CCC3D8`
- **Surface Tint:** `#702AED`

---

## Typography (Inter)

| Token | Size | Weight | Line Height | Letter Spacing |
| :--- | :--- | :--- | :--- | :--- |
| **h1** | 32px | 700 | 40px | -0.02em |
| **h2** | 24px | 700 | 32px | -0.01em |
| **h3** | 20px | 600 | 28px | - |
| **body-lg** | 16px | 400 | 24px | - |
| **body-md** | 14px | 400 | 20px | - |
| **label-bold** | 12px | 600 | 16px | - |
| **label-sm** | 12px | 500 | 16px | - |

---

## 📏 Layout & Spacing

| Token | Value |
| :--- | :--- |
| **Container Margin** | 20px |
| **Gutter** | 16px |
| **Stack SM** | 8px |
| **Stack MD** | 16px |
| **Stack LG** | 24px |
| **Stack XL** | 32px |

### Border Radius
- **Small (sm):** 0.25rem
- **Default:** 0.5rem
- **Medium (md):** 0.75rem (12px)
- **Large (lg):** 1rem
- **Extra Large (xl):** 1.5rem
- **Full:** 9999px

---

## 📱 Screen Instances

The following screen instances are defined in this project:

| Screen ID | Width | Height | Type |
| :--- | :--- | :--- | :--- |
| `5a99e1e0b2d4464092d5b7119d24fc05` | 390 | 884 | SCREEN |
| `5d00e58f7a894e2998c020ba23961e9b` | 390 | 1159 | SCREEN |
| `6c20821baba349d9a847f6de70054310` | 390 | 1079 | SCREEN |
| `72c73aaf24094ccabe58687d8b269e5b` | 390 | 948 | SCREEN |
| `7572f2ef8245437b9bc60c8669614cb1` | 390 | 884 | SCREEN |
| `8e413c9873bd4040b46380e9176fde51` | 390 | 884 | SCREEN |
| `922c56169c534a458383fe2009e8f35a` | 390 | 884 | SCREEN |
| `a325bb579aca49d5838a7c6609d8a3cf` | 390 | 1150 | SCREEN |
| `abbf51e47ec5492c950b3ca54b7e08a6` | 390 | 1076 | SCREEN |
| `b133f5cc59d34b9c80268f2a82e1bf49` | 390 | 948 | SCREEN |
| `bddf771425ec42399e238010820e076e` | 390 | 1678 | SCREEN |
| `be909387b59f4b528512540af63cffc3` | 390 | 1404 | SCREEN |
| `cae2335444eb499c955a311d71386305` | 390 | 1205 | SCREEN |
| `e950db51b5c243de833386c585696bfe` | 390 | 884 | SCREEN |
| `f0cbf3bb54ff4cd1ba92016e5e20fda2` | 390 | 1161 | SCREEN |
| `assets-a6faf5ee695444a1b07efc57a9ac5fd8-1777903171868` | 960 | 540 | DESIGN_SYSTEM_INSTANCE |

---

## 💎 Component Guidelines

### Buttons
- **Primary CTA:** Pill-shaped, #6B21E8 background, white text. Large tap target (min 48px height).
- **Secondary:** Pill-shaped, soft lavender #C4B5FD background with primary purple text.

### Cards
- **Service Card:** 12px radius, white background, subtle shadow. Top section for imagery, bottom section for expert details and pricing.
- **Booking Card:** Condensed version with a clear "Book Now" pill button integrated into the layout.

### Input Fields
- **Search Bar:** 12px radius, white background, light grey border (#E2E8F0) that turns primary purple on focus. Include a search icon in the leading position.

### Navigation
- **Bottom Bar:** Blur-effect background (90% white) with icons for Home, Bookings, Profile, and Chat. Active states use the primary purple.
