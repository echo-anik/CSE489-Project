# PC Builder App - Wireframe Diagrams

## Screen Flow Overview

```
Splash Screen
    ↓
Authentication (Login/Register)
    ↓
Home/Dashboard
    ├→ Component Categories
    │   ├→ Component List (by category)
    │   │   ├→ Component Detail View
    │   │   └→ Add to Build
    │   └→ Search/Filter
    ├→ Build Configurator
    │   ├→ Compatibility Check View
    │   ├→ Performance Analysis
    │   └→ Save Build
    ├→ Saved Builds
    │   ├→ Build Templates
    │   ├→ Edit Build
    │   └→ Delete Build
    ├→ Compare Components
    │   └→ Side-by-side Comparison
    ├→ Share Build
    │   ├→ Generate Link
    │   ├→ Export Text
    │   └→ Generate Image
    └→ Profile/Settings
```

---

## 1. Splash Screen

```
┌─────────────────────────────────────┐
│                                     │
│                                     │
│            [APP LOGO]               │
│                                     │
│         PC Builder Pro              │
│                                     │
│                                     │
│         Loading...                  │
│         ═══════════                 │
│                                     │
│                                     │
└─────────────────────────────────────┘
```

**Elements:**

- App logo/icon centered
- App name
- Loading indicator
- Auto-navigates to Login or Home

---

## 2. Authentication Screen (Login)

```
┌─────────────────────────────────────┐
│  ← Back                             │
│                                     │
│         [LOGO]                      │
│                                     │
│      Welcome Back                   │
│                                     │
│  Email                              │
│  ┌───────────────────────────────┐ │
│  │ user@example.com              │ │
│  └───────────────────────────────┘ │
│                                     │
│  Password                           │
│  ┌───────────────────────────────┐ │
│  │ ••••••••••                [👁] │ │
│  └───────────────────────────────┘ │
│                                     │
│         Forgot Password?            │
│                                     │
│  ┌───────────────────────────────┐ │
│  │        LOGIN                  │ │
│  └───────────────────────────────┘ │
│                                     │
│   Don't have an account? Sign Up   │
│                                     │
│  ─────── OR ───────                │
│                                     │
│  [ Continue as Guest ]              │
│                                     │
└─────────────────────────────────────┘
```

**Elements:**

- Back button
- Logo
- Email input field
- Password input field with show/hide toggle
- Forgot password link
- Login button (primary)
- Sign up link
- Continue as guest option (limited features)

---

## 3. Registration Screen

```
┌─────────────────────────────────────┐
│  ← Back                             │
│                                     │
│      Create Account                 │
│                                     │
│  Full Name                          │
│  ┌───────────────────────────────┐ │
│  │                               │ │
│  └───────────────────────────────┘ │
│                                     │
│  Email                              │
│  ┌───────────────────────────────┐ │
│  │                               │ │
│  └───────────────────────────────┘ │
│                                     │
│  Password                           │
│  ┌───────────────────────────────┐ │
│  │                           [👁] │ │
│  └───────────────────────────────┘ │
│  • At least 8 characters            │
│                                     │
│  Confirm Password                   │
│  ┌───────────────────────────────┐ │
│  │                           [👁] │ │
│  └───────────────────────────────┘ │
│                                     │
│  ┌───────────────────────────────┐ │
│  │      CREATE ACCOUNT           │ │
│  └───────────────────────────────┘ │
│                                     │
│   Already have an account? Login   │
│                                     │
└─────────────────────────────────────┘
```

**Elements:**

- Back button
- Full name field
- Email field
- Password field with validation hints
- Confirm password field
- Create account button
- Login link

---

## 4. Home/Dashboard

```
┌─────────────────────────────────────┐
│  ☰  PC Builder        🔔  [Avatar]  │
├─────────────────────────────────────┤
│                                     │
│  🔍 Search components...            │
│                                     │
│  ┌─ Current Build ─────────────┐   │
│  │ Gaming Build #1         [📝] │   │
│  │ ────────────────────────     │   │
│  │ ✅ CPU: Ryzen 5 5600X        │   │
│  │ ✅ GPU: RTX 3060 Ti          │   │
│  │ ⚠️  Motherboard: Not selected│   │
│  │ ❌ RAM: Not compatible       │   │
│  │ ⚪ Storage: Not selected     │   │
│  │ ⚪ PSU: Not selected         │   │
│  │ ⚪ Case: Not selected        │   │
│  │                              │   │
│  │ Compatibility: 60%           │   │
│  │ Est. Power: 320W             │   │
│  │                              │   │
│  │ [Continue Building]          │   │
│  └──────────────────────────────┘   │
│                                     │
│  ┌─ Quick Actions ──────────────┐   │
│  │ [🔧 New Build]  [📋 Saved]   │   │
│  │ [⚡ Templates]  [🔄 Compare] │   │
│  └──────────────────────────────┘   │
│                                     │
│  Component Categories               │
│  ┌────────┐ ┌────────┐ ┌────────┐  │
│  │  [🖥️]  │ │  [🎮]  │ │  [💾]  │  │
│  │  CPU   │ │  GPU   │ │ Mobo   │  │
│  └────────┘ └────────┘ └────────┘  │
│  ┌────────┐ ┌────────┐ ┌────────┐  │
│  │  [📊]  │ │  [💿]  │ │  [⚡]  │  │
│  │  RAM   │ │Storage │ │  PSU   │  │
│  └────────┘ └────────┘ └────────┘  │
│  ┌────────┐                         │
│  │  [📦]  │                         │
│  │  Case  │                         │
│  └────────┘                         │
│                                     │
└─────────────────────────────────────┘
```

**Elements:**

- Hamburger menu
- Notification bell
- User avatar
- Search bar
- Current build overview card
  - Build name with edit button
  - Component slots with status icons
  - Compatibility percentage
  - Power consumption estimate
  - Continue building button
- Quick action buttons
- Category grid (7 categories)
- Bottom navigation (if used)

---

## 5. Component Category List (e.g., CPU)

```
┌─────────────────────────────────────┐
│  ← CPUs              [🔍] [⚙️]      │
├─────────────────────────────────────┤
│  🔍 Search CPUs...                  │
│                                     │
│  Filters: All Brands ▼  Price ▼    │
│  [Clear Filters]                    │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │ [IMG] AMD Ryzen 5 5600X    ⭐4.8│ │
│ │       6 Cores / 12 Threads      │ │
│ │       Socket: AM4               │ │
│ │       TDP: 65W                  │ │
│ │       ──────────────            │ │
│ │       $199 - $229               │ │
│ │       🏪 3 retailers             │ │
│ │       [+ Add to Build]          │ │
│ └─────────────────────────────────┘ │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │ [IMG] Intel Core i5-12600K ⭐4.7│ │
│ │       10 Cores / 16 Threads     │ │
│ │       Socket: LGA1700           │ │
│ │       TDP: 125W                 │ │
│ │       ──────────────            │ │
│ │       $289 - $319               │ │
│ │       🏪 5 retailers             │ │
│ │       [+ Add to Build]          │ │
│ └─────────────────────────────────┘ │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │ [IMG] AMD Ryzen 7 5800X3D  ⭐4.9│ │
│ │       8 Cores / 16 Threads      │ │
│ │       Socket: AM4               │ │
│ │       TDP: 105W                 │ │
│ │       ──────────────            │ │
│ │       $349 - $399               │ │
│ │       🏪 4 retailers             │ │
│ │       [+ Add to Build]          │ │
│ └─────────────────────────────────┘ │
│                                     │
│         [Load More...]              │
│                                     │
└─────────────────────────────────────┘
```

**Elements:**

- Back button with category name
- Search icon and filter icon
- Search bar
- Active filters display
- Component cards with:
  - Component image
  - Name and rating
  - Key specifications
  - Price range
  - Retailer count
  - Add to build button
- Load more pagination
- Pull-to-refresh functionality

---

## 6. Component Detail View

```
┌─────────────────────────────────────┐
│  ← Back                  [⭐] [🔗]  │
├─────────────────────────────────────┤
│                                     │
│     [  COMPONENT IMAGE  ]           │
│         (Swipeable)                 │
│                                     │
│  AMD Ryzen 5 5600X              ⭐  │
│  6-Core Desktop Processor           │
│                                     │
│  ─── Specifications ───             │
│  • Socket: AM4                      │
│  • Cores: 6 / Threads: 12           │
│  • Base Clock: 3.7 GHz              │
│  • Boost Clock: 4.6 GHz             │
│  • TDP: 65W                         │
│  • Cache: 35MB                      │
│  • Integrated GPU: No               │
│  • Generation: Zen 3                │
│                                     │
│  ─── Price Comparison ───           │
│  ┌─────────────────────────────┐   │
│  │ 🏪 TechStore    $199  [→]   │   │
│  │    Updated: 2 hours ago     │   │
│  ├─────────────────────────────┤   │
│  │ 🏪 PC World     $215  [→]   │   │
│  │    Updated: 1 day ago       │   │
│  ├─────────────────────────────┤   │
│  │ 🏪 CompuMart    $229  [→]   │   │
│  │    Updated: 3 hours ago     │   │
│  └─────────────────────────────┘   │
│                                     │
│  ─── Compatibility ───              │
│  ✅ Compatible with current build   │
│                                     │
│  ┌───────────────────────────────┐ │
│  │    [+ Add to Build]           │ │
│  └───────────────────────────────┘ │
│                                     │
│  [ Compare with Similar ]           │
│                                     │
└─────────────────────────────────────┘
```

**Elements:**

- Back button
- Favorite icon
- Share icon
- Image gallery (swipeable)
- Component name and rating
- Full specifications list
- Price comparison table with:
  - Retailer name
  - Price
  - Last updated timestamp
  - Link to retailer
- Compatibility status
- Add to build button (primary)
- Compare button (secondary)

---

## 7. Filter Bottom Sheet

```
┌─────────────────────────────────────┐
│                                     │
│  ═══════════════════════════════    │ ← Drag handle
│                                     │
│  Filters                    [Reset] │
│                                     │
│  Brand                              │
│  ☑ AMD         ☐ Intel              │
│  ☐ ASUS        ☐ MSI                │
│  ☐ Gigabyte    ☐ Show All...        │
│                                     │
│  Price Range                        │
│  ┌─────●═══════●─────┐              │
│  $0        $199      $500+          │
│                                     │
│  Socket Type                        │
│  ☐ AM4         ☐ AM5                │
│  ☐ LGA1700     ☐ LGA1200            │
│                                     │
│  Cores                              │
│  ☐ 4-6         ☐ 8-12               │
│  ☐ 16+                              │
│                                     │
│  TDP                                │
│  ☐ 0-65W       ☐ 66-125W            │
│  ☐ 126W+                            │
│                                     │
│  Performance Tier                   │
│  ☐ Budget      ☐ Mid-Range          │
│  ☐ High-End    ☐ Enthusiast         │
│                                     │
│  ┌───────────────────────────────┐ │
│  │     Apply Filters (12)        │ │
│  └───────────────────────────────┘ │
│                                     │
└─────────────────────────────────────┘
```

**Elements:**

- Drag handle
- Reset button
- Brand checkboxes
- Price range slider
- Socket type checkboxes
- Cores checkboxes
- TDP checkboxes
- Performance tier checkboxes
- Apply button showing count

---

## 8. Build Configurator

```
┌─────────────────────────────────────┐
│  ← Builds        My Gaming Build [✏]│
├─────────────────────────────────────┤
│  [Performance] [Compatibility] [⋮]  │
├─────────────────────────────────────┤
│                                     │
│  CPU                         [+]    │
│  ┌─────────────────────────────┐   │
│  │ [IMG] AMD Ryzen 5 5600X     │   │
│  │       $199              [×] │   │
│  └─────────────────────────────┘   │
│                                     │
│  GPU                         [+]    │
│  ┌─────────────────────────────┐   │
│  │ [IMG] RTX 3060 Ti           │   │
│  │       $399              [×] │   │
│  └─────────────────────────────┘   │
│                                     │
│  Motherboard                 [+]    │
│  ⚠️ Not selected                    │
│  └─ Select compatible motherboard   │
│                                     │
│  RAM                         [+]    │
│  ❌ DDR5 incompatible with AM4      │
│  ┌─────────────────────────────┐   │
│  │ [IMG] 16GB DDR5-6000        │   │
│  │       $89               [×] │   │
│  └─────────────────────────────┘   │
│                                     │
│  Storage                     [+]    │
│  ⚪ Not selected                    │
│                                     │
│  PSU                         [+]    │
│  ⚪ Not selected                    │
│  └─ Recommended: 550W+              │
│                                     │
│  Case                        [+]    │
│  ⚪ Not selected                    │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │ Total: $598    Estimated Power: │ │
│ │                320W / ???W      │ │
│ │ [💾 Save] [🔗 Share] [📊 Analyze]│ │
│ └─────────────────────────────────┘ │
│                                     │
└─────────────────────────────────────┘
```

**Elements:**

- Back button
- Build name with edit button
- Tab navigation (Performance, Compatibility, More)
- Component slots (7 categories)
- Status indicators (✅⚠️❌⚪)
- Add/Remove buttons per slot
- Compatibility warnings
- Recommendations
- Bottom summary bar:
  - Total price
  - Power consumption
  - Save, Share, Analyze buttons

---

## 9. Compatibility Check View

```
┌─────────────────────────────────────┐
│  ← Back         Compatibility Check │
├─────────────────────────────────────┤
│                                     │
│      Overall Status: 65%            │
│      ████████░░░░░░░                │
│                                     │
│  ✅ Compatible (3)                  │
│  ┌─────────────────────────────┐   │
│  │ ✅ CPU ↔ GPU                 │   │
│  │    No bottleneck detected    │   │
│  ├─────────────────────────────┤   │
│  │ ✅ GPU ↔ Case                │   │
│  │    Length: 280mm < 320mm     │   │
│  ├─────────────────────────────┤   │
│  │ ✅ Motherboard ↔ Case        │   │
│  │    ATX fits in ATX case      │   │
│  └─────────────────────────────┘   │
│                                     │
│  ⚠️ Warnings (2)                    │
│  ┌─────────────────────────────┐   │
│  │ ⚠️ PSU Wattage               │   │
│  │    500W recommended for      │   │
│  │    320W load + 20% margin    │   │
│  │    [View PSUs]               │   │
│  ├─────────────────────────────┤   │
│  │ ⚠️ RAM Configuration         │   │
│  │    Single channel mode       │   │
│  │    Consider 2x8GB kit        │   │
│  │    [View RAM]                │   │
│  └─────────────────────────────┘   │
│                                     │
│  ❌ Errors (1)                      │
│  ┌─────────────────────────────┐   │
│  │ ❌ CPU ↔ Motherboard         │   │
│  │    Socket mismatch           │   │
│  │    AM4 ≠ LGA1700             │   │
│  │    [Fix This]                │   │
│  └─────────────────────────────┘   │
│                                     │
│  ⚪ Missing Components (2)          │
│  • Storage not selected             │
│  • Case not selected                │
│                                     │
└─────────────────────────────────────┘
```

**Elements:**

- Back button
- Overall compatibility percentage
- Progress bar
- Grouped validation results:
  - Compatible checks (green)
  - Warnings (yellow)
  - Errors (red)
  - Missing components (gray)
- Detailed explanations
- Action buttons to fix issues

---

## 10. Performance Analysis View

```
┌─────────────────────────────────────┐
│  ← Back        Performance Analysis │
├─────────────────────────────────────┤
│                                     │
│  Gaming Performance                 │
│  ┌─────────────────────────────┐   │
│  │        ╭─────╮               │   │
│  │     85%│     │               │   │
│  │        │  ⭐  │               │   │
│  │        ╰─────╯               │   │
│  │    1080p High/Ultra           │   │
│  │    60+ FPS in most games     │   │
│  └─────────────────────────────┘   │
│                                     │
│  Productivity Score                 │
│  ┌─────────────────────────────┐   │
│  │        ╭─────╮               │   │
│  │     72%│     │               │   │
│  │        ╰─────╯               │   │
│  │    Good for multitasking     │   │
│  │    Video editing capable     │   │
│  └─────────────────────────────┘   │
│                                     │
│  Bottleneck Analysis                │
│  ┌─────────────────────────────┐   │
│  │ CPU: ████████░░  80%         │   │
│  │ GPU: ██████████  100%        │   │
│  │                              │   │
│  │ ⚠️ GPU may bottleneck CPU    │   │
│  │    slightly in CPU-heavy     │   │
│  │    games. Consider RTX 3070  │   │
│  └─────────────────────────────┘   │
│                                     │
│  Power Breakdown                    │
│  ┌─────────────────────────────┐   │
│  │ CPU:     65W  ████░░░░░░     │   │
│  │ GPU:    200W  ████████░░     │   │
│  │ Other:   55W  ██░░░░░░░░     │   │
│  │ Total:  320W                 │   │
│  │                              │   │
│  │ Recommended PSU: 550W+       │   │
│  │ (20% safety margin)          │   │
│  └─────────────────────────────┘   │
│                                     │
│  [View Recommendations]             │
│                                     │
└─────────────────────────────────────┘
```

**Elements:**

- Back button
- Gaming performance gauge
- Productivity score gauge
- Bottleneck analysis bars
- Power consumption breakdown
- PSU recommendation
- Recommendations button

---

## 11. Saved Builds List

```
┌─────────────────────────────────────┐
│  ← Back             Saved Builds    │
├─────────────────────────────────────┤
│  [My Builds] [Templates]            │
├─────────────────────────────────────┤
│                                     │
│  [+ New Build]                      │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │ Gaming Build #1          [⋮]    │ │
│ │ Modified: 2 hours ago           │ │
│ │ ─────────────────               │ │
│ │ CPU • GPU • Motherboard         │ │
│ │ RAM • Storage • PSU • Case      │ │
│ │ ─────────────────               │ │
│ │ Total: $1,249  ✅ 100%          │ │
│ │ 💚 Gaming: 85%  ⚡ 420W         │ │
│ └─────────────────────────────────┘ │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │ Budget Office PC         [⋮]    │ │
│ │ Modified: 1 day ago             │ │
│ │ ─────────────────               │ │
│ │ CPU • GPU • Motherboard         │ │
│ │ RAM • Storage • PSU • Case      │ │
│ │ ─────────────────               │ │
│ │ Total: $549    ⚠️ 75%           │ │
│ │ 💼 Office: 90%  ⚡ 180W         │ │
│ └─────────────────────────────────┘ │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │ Workstation Draft        [⋮]    │ │
│ │ Modified: 3 days ago            │ │
│ │ ─────────────────               │ │
│ │ CPU • GPU • ⚠️ • RAM • Storage  │ │
│ │ PSU • ⚪                         │ │
│ │ ─────────────────               │ │
│ │ Total: $2,100  ❌ 45%           │ │
│ │ 💼 Productivity: 95%  ⚡ 550W   │ │
│ └─────────────────────────────────┘ │
│                                     │
│         [Pull to refresh]           │
│                                     │
└─────────────────────────────────────┘
```

**Elements:**

- Back button
- Tab navigation (My Builds / Templates)
- New build button
- Build cards showing:
  - Build name
  - Last modified time
  - Component list with status
  - Total price
  - Compatibility percentage
  - Performance scores
  - Power consumption
  - Options menu (⋮)
- Pull-to-refresh
- Swipe actions (edit/delete)

---

## 12. Build Templates

```
┌─────────────────────────────────────┐
│  ← Back          Build Templates    │
├─────────────────────────────────────┤
│  [My Builds] [Templates]            │
├─────────────────────────────────────┤
│                                     │
│ ┌─────────────────────────────────┐ │
│ │     🎮 Budget Gaming             │ │
│ │     ─────────────                │ │
│ │     1080p gaming at 60+ FPS     │ │
│ │     Perfect for esports          │ │
│ │     ─────────────                │ │
│ │     Ryzen 5 5600 • RX 6600      │ │
│ │     16GB DDR4 • 500GB SSD       │ │
│ │     ─────────────                │ │
│ │     Total: $699                  │ │
│ │     💚 Gaming: 75%               │ │
│ │                                  │ │
│ │     [Use This Template]          │ │
│ └─────────────────────────────────┘ │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │     🔥 High-End Gaming           │ │
│ │     ─────────────                │ │
│ │     4K gaming at ultra settings │ │
│ │     Ray tracing capable          │ │
│ │     ─────────────                │ │
│ │     Ryzen 7 5800X3D • RTX 4070  │ │
│ │     32GB DDR4 • 1TB NVMe        │ │
│ │     ─────────────                │ │
│ │     Total: $1,499                │ │
│ │     💚 Gaming: 95%               │ │
│ │                                  │ │
│ │     [Use This Template]          │ │
│ └─────────────────────────────────┘ │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │     💼 Workstation Pro           │ │
│ │     ─────────────                │ │
│ │     Content creation & rendering│ │
│ │     Heavy multitasking           │ │
│ │     ─────────────                │ │
│ │     Ryzen 9 5950X • RTX 4060 Ti │ │
│ │     64GB DDR4 • 2TB NVMe        │ │
│ │     ─────────────                │ │
│ │     Total: $2,199                │ │
│ │     💼 Productivity: 98%         │ │
│ │                                  │ │
│ │     [Use This Template]          │ │
│ └─────────────────────────────────┘ │
│                                     │
└─────────────────────────────────────┘
```

**Elements:**

- Back button
- Tab navigation
- Template cards with:
  - Icon and name
  - Description
  - Key components
  - Total price
  - Performance score
  - Use template button
- Scrollable list

---

## 13. Component Comparison

```
┌─────────────────────────────────────┐
│  ← Back            Compare CPUs     │
├─────────────────────────────────────┤
│  [Select Items to Compare]  [Clear]│
├─────────────────────────────────────┤
│                                     │
│         [IMG]          [IMG]        │
│     Ryzen 5 5600X  i5-12600K       │
│     ────────────────────────        │
│                                     │
│ │ Price       │ $199  │ $289  │    │
│ │─────────────│───────│───────│    │
│ │ Socket      │ AM4   │LGA1700│    │
│ │─────────────│───────│───────│    │
│ │ Cores       │ 6     │ 10    │ ✓  │
│ │─────────────│───────│───────│    │
│ │ Threads     │ 12    │ 16    │ ✓  │
│ │─────────────│───────│───────│    │
│ │ Base Clock  │3.7GHz │3.7GHz │    │
│ │─────────────│───────│───────│    │
│ │ Boost Clock │4.6GHz │4.9GHz │ ✓  │
│ │─────────────│───────│───────│    │
│ │ TDP         │ 65W   │ 125W  │ ✓  │
│ │─────────────│───────│───────│    │
│ │ Cache       │ 35MB  │ 20MB  │ ✓  │
│ │─────────────│───────│───────│    │
│ │ iGPU        │ No    │ Yes   │ ✓  │
│ │─────────────│───────│───────│    │
│ │ Generation  │ Zen 3 │ Alder │    │
│ │             │       │ Lake  │    │
│ │─────────────│───────│───────│    │
│                                     │
│  Winner by specs: i5-12600K (6/9)  │
│  Better value: Ryzen 5 5600X       │
│                                     │
│  [Add to Build]    [Add to Build]  │
│                                     │
└─────────────────────────────────────┘
```

**Elements:**

- Back button with category
- Component selector
- Clear button
- Component images
- Comparison table with:
  - Spec rows
  - Values for each component
  - Better value indicator (✓)
- Summary analysis
- Add to build buttons

---

## 14. Share Build Screen

```
┌─────────────────────────────────────┐
│  ← Back            Share Build      │
├─────────────────────────────────────┤
│                                     │
│         Gaming Build #1             │
│         ──────────────              │
│                                     │
│  Share via Link                     │
│  ┌─────────────────────────────┐   │
│  │ pcbuilder.app/b/xyz123  [📋]│   │
│  └─────────────────────────────┘   │
│  [ Generate New Link ]              │
│                                     │
│  ───────────────                    │
│                                     │
│  Export as Text                     │
│  ┌─────────────────────────────────┐│
│  │ Gaming Build #1                 ││
│  │ Total: $1,249                   ││
│  │                                 ││
│  │ CPU: AMD Ryzen 5 5600X - $199  ││
│  │ GPU: RTX 3060 Ti - $399        ││
│  │ Motherboard: B550 - $129       ││
│  │ RAM: 16GB DDR4 - $89           ││
│  │ ...                             ││
│  │                                 ││
│  │ Compatibility: ✅ 100%          ││
│  │ Est. Power: 420W                ││
│  └─────────────────────────────────┘│
│  [ Copy Text ] [ Share Text ]       │
│                                     │
│  ───────────────                    │
│                                     │
│  Export as Image                    │
│  ┌─────────────────────────────┐   │
│  │   [Preview of build image]   │   │
│  │   with components and specs  │   │
│  └─────────────────────────────┘   │
│  [ Generate Image ] [ Share Image ] │
│                                     │
│  ───────────────                    │
│                                     │
│  Share to Social                    │
│  [📱] [✉️] [💬] [⋯ More]            │
│                                     │
└─────────────────────────────────────┘
```

**Elements:**

- Back button
- Build name
- Shareable link section with copy button
- Text export preview with actions
- Image preview with actions
- Social sharing buttons
- Native share sheet integration

---

## 15. Profile/Settings Screen

```
┌─────────────────────────────────────┐
│  ← Back              Profile        │
├─────────────────────────────────────┤
│                                     │
│         [Avatar Image]              │
│                                     │
│         John Doe                    │
│         john@example.com            │
│         [Edit Profile]              │
│                                     │
│  ─────────────────────              │
│                                     │
│  Account                            │
│  • Change Password              >   │
│  • Email Preferences            >   │
│  • Connected Accounts           >   │
│                                     │
│  Preferences                        │
│  • Currency              USD    >   │
│  • Price Alerts          ON     ⚫  │
│  • Compatibility Warnings ON    ⚫  │
│  • Dark Mode            AUTO    >   │
│                                     │
│  Data & Storage                     │
│  • Sync Settings                >   │
│  • Clear Cache                  >   │
│  • Export My Builds             >   │
│  • Delete Account               >   │
│                                     │
│  About                              │
│  • App Version          1.0.0       │
│  • Privacy Policy               >   │
│  • Terms of Service             >   │
│  • Rate App                     >   │
│  • Help & Support               >   │
│                                     │
│  ┌───────────────────────────────┐ │
│  │         Sign Out              │ │
│  └───────────────────────────────┘ │
│                                     │
└─────────────────────────────────────┘
```

**Elements:**

- Back button
- Profile picture
- User name and email
- Edit profile button
- Settings grouped by category:
  - Account settings
  - Preferences with toggles
  - Data & storage options
  - About section
- Sign out button

---

## Navigation Patterns

### Bottom Navigation (Optional)

```
┌─────────────────────────────────────┐
│                                     │
│         (Screen Content)            │
│                                     │
├─────────────────────────────────────┤
│  [🏠]    [🔧]    [💾]    [👤]      │
│  Home   Build   Saved  Profile     │
└─────────────────────────────────────┘
```

### Drawer Menu

```
┌─────────────────────┐
│ [Avatar] John Doe   │
│ john@example.com    │
├─────────────────────┤
│ 🏠 Home             │
│ 🔧 New Build        │
│ 💾 Saved Builds     │
│ ⚡ Templates        │
│ 🔄 Compare          │
│ ⚙️ Settings         │
│ ❓ Help             │
├─────────────────────┤
│ 🚪 Sign Out         │
└─────────────────────┘
```

---

## Interaction Patterns

### Component Selection Flow

1. Tap category → Component list
2. Tap component → Detail view
3. Tap "Add to Build" → Returns to configurator
4. Auto-check compatibility

### Build Creation Flow

1. Home → New Build
2. Name build
3. Add components (any order)
4. View compatibility feedback
5. Save build

### Filter Application

1. Tap filter icon
2. Bottom sheet appears
3. Select filters
4. Tap "Apply"
5. List updates with animation

### Pull-to-Refresh

- Available on: Component lists, Saved builds, Prices
- Syncs latest data from backend

### Swipe Actions

- Swipe left on build: Delete
- Swipe right on build: Edit/Share

---

## Color Coding System

### Status Indicators

- ✅ **Green**: Compatible/Complete
- ⚠️ **Yellow**: Warning/Attention needed
- ❌ **Red**: Error/Incompatible
- ⚪ **Gray**: Not selected/Neutral

### Component Categories (Suggested Colors)

- CPU: Blue
- GPU: Green
- Motherboard: Purple
- RAM: Orange
- Storage: Teal
- PSU: Yellow
- Case: Gray

---

## Responsive Design Notes

### Portrait Mode (Primary)

- Single column layout
- Full-width cards
- Bottom sheet for filters
- Bottom navigation or drawer

### Landscape Mode

- Two-column layout where applicable
- Side panel for filters
- Horizontal component lists
- Side navigation

### Tablet Optimizations

- Master-detail view for component browsing
- Split view for comparison
- Larger images and typography
- More information density

---

## Offline Indicators

### Online Status

```
┌─────────────────────────────────────┐
│  ☰  PC Builder        🔔  [Avatar]  │
│  🟢 Online - Prices updated 2h ago  │
└─────────────────────────────────────┘
```

### Offline Status

```
┌─────────────────────────────────────┐
│  ☰  PC Builder        🔔  [Avatar]  │
│  🔴 Offline - Using cached data     │
└─────────────────────────────────────┘
```

### Sync Status

```
┌─────────────────────────────────────┐
│  ☰  PC Builder        🔔  [Avatar]  │
│  🔄 Syncing... (3 pending changes)  │
└─────────────────────────────────────┘
```

---

## Loading States

### Skeleton Screens

- Component lists show skeleton cards
- Images show placeholder boxes
- Text shows gray bars
- Smooth fade-in animation

### Refresh Indicators

- Pull-to-refresh: Standard spinner
- Bottom pagination: Small spinner
- Inline actions: Button spinner

---

## Empty States

### No Saved Builds

```
┌─────────────────────────────────────┐
│                                     │
│         [Icon: Empty Box]           │
│                                     │
│      No Saved Builds Yet            │
│                                     │
│   Start building your dream PC!     │
│                                     │
│      [Create New Build]             │
│                                     │
└─────────────────────────────────────┘
```

### Search No Results

```
┌─────────────────────────────────────┐
│                                     │
│      [Icon: Magnifying Glass]       │
│                                     │
│      No Results Found               │
│                                     │
│   Try adjusting your filters or     │
│   search terms                      │
│                                     │
│      [Clear Filters]                │
│                                     │
└─────────────────────────────────────┘
```

---

## Notifications/Toasts

### Success

```
┌─────────────────────────────────────┐
│ ✓ Component added to build          │
└─────────────────────────────────────┘
```

### Warning

```
┌─────────────────────────────────────┐
│ ⚠ This may cause compatibility issue│
└─────────────────────────────────────┘
```

### Error

```
┌─────────────────────────────────────┐
│ ✗ Failed to sync. Check connection  │
└─────────────────────────────────────┘
```

### Info

```
┌─────────────────────────────────────┐
│ ℹ Prices updated 5 minutes ago      │
└─────────────────────────────────────┘
```

---

## Modal Dialogs

### Confirm Delete

```
┌─────────────────────────────────────┐
│  Delete Build                       │
├─────────────────────────────────────┤
│                                     │
│  Are you sure you want to delete    │
│  "Gaming Build #1"?                 │
│                                     │
│  This action cannot be undone.      │
│                                     │
│  [Cancel]        [Delete]           │
│                                     │
└─────────────────────────────────────┘
```

### Rename Build

```
┌─────────────────────────────────────┐
│  Rename Build                  [×]  │
├─────────────────────────────────────┤
│                                     │
│  Build Name                         │
│  ┌───────────────────────────────┐ │
│  │ Gaming Build #1               │ │
│  └───────────────────────────────┘ │
│                                     │
│  [Cancel]        [Save]             │
│                                     │
└─────────────────────────────────────┘
```

---

## End of Wireframes
