# SwiftUI Visual Guide

A hands-on SwiftUI learning app where every example is real, running code — move a control and watch the view and the code change together.

<p>
  <img src="docs/screenshots/learn.svg" width="200" alt="Learn screen">
  <img src="docs/screenshots/playground.svg" width="200" alt="Playground screen">
  <img src="docs/screenshots/cheat-sheet.svg" width="200" alt="Cheat sheet screen">
  <img src="docs/screenshots/practice.svg" width="200" alt="Practice screen">
</p>

*The images above are illustrative renders of the main screens, not device captures.*

## What it is

SwiftUI Visual Guide teaches SwiftUI by showing it rather than describing it. Every lesson pairs a short explanation with a live example you can change, and with the exact snippet that produces it. From there the app fans out into a searchable cheat sheet, a visual modifier library, a playground you can build in, and a practice system that tracks what you know.

No images, no web views, no bundled video: every pixel in the app is drawn by SwiftUI itself.

## Features

**Learn**
- Eight chapters, from foundations through navigation and lists to a *Beyond the basics* chapter on custom layout, preferences, `Canvas`, matched geometry, `Gauge`, `ShareLink`, accessibility and Charts
- Every lesson is one live example with sliders, toggles, text fields and drop-down menus, plus code that rewrites itself
- The Buttons lesson is a button lab: drop-downs for the style, the border shape, the size and the colour, a corner slider, and your own padding once you pick a custom size
- The Strokes & Borders lesson is a stroke lab: drop-downs for the shape, the outline (border, edge or fill), the colour and the line (solid, dashed or dotted), a width and radius slider, and a toggle for a fill under the border
- The Animation lesson is a curve lab: twenty curves in one grid — linear, the three easings, default, the built-in springs, interactive and interpolating springs, a hand-written timing curve, speed, delay, repeats and a forever loop — each one playing the moment it is tapped, buttons for what moves (a shape, a circle, text, an icon or a card), text buttons for the animations only text has (`numericText` rolling digits, `interpolate` morphing a word, `opacity` and `identity`), and the whole snippet printed below for every choice
- The code block under a lesson wraps instead of scrolling sideways, so the entire snippet for the current choice is always in view
- A light/dark split preview to see semantic colours adapt side by side
- Bookmark lessons, keep per-lesson notes, and mark lessons learned
- A Continue card that picks up at the next lesson, naming its chapter and progress, and switches to a practice prompt once everything is learned
- A tip of the day on the Learn screen, rotating through thirty short tips with a code snippet and a link to the entry behind it; dismissing it brings it back tomorrow
- A daily challenge card: one question a day, a different chapter each day, kept with the answer and a streak of days answered
- A Check yourself question at the end of every lesson, with the explanation in place and a quiet record of the result
- Study a chapter as flash cards: its lessons as a deck, swipe right when you could explain one, left to see it again, then a summary and a redeal of the ones you missed
- The SF Symbols lesson includes a searchable browser of every symbol the device can draw — the full 7,000+ name catalogue from SF Symbols 8, filtered to what this iOS version has
- Open any generated code block in the playground, or in the code lab when the snippet is beyond what it reads

**Modifiers**
- 70 modifiers, each with a live preview and a control to move or something to tap
- Every modifier's page links straight to its cheat sheet entry, the lesson that teaches it, and the playground, so the snippet can be tried at once
- The rest of SwiftUI's modifiers — 276 in all — are listed in the cheat sheet, and each of those that has a side-by-side page links to it
- Filter by category or search the library

**Cheat sheet**
- 362 entries, grouped by what they modify — text, images, controls, lists, sheets and so on — including iOS 26, text input, styles and advanced SwiftUI
- Each entry has its signature, a one-line note, a link to the lesson that teaches it and a code card; 295 of them also render a live example with a control to move or something to tap, and the rest say plainly why no tile can show them
- Charts, popovers, matched geometry, `drawingGroup`, scroll transitions and the other visual iOS APIs are shown running rather than only in code
- Star entries and filter to your favourites, or to the ones you opened most recently
- Compare any two entries side by side — pick each from a searchable list and see both live examples, signatures, notes and a line naming what differs
- Open any entry live, expand it in place, tap an effect tile to try it and see its code, or study the sheet as flash cards with multiple-choice answers

**Playground**
- Build a view from parts — stacks, shapes, text, images, photos, gradients and spacers — nested as deep as you like, added with a tap, duplicated in one, and reordered with a drag
- Lay a stack out properly: alignment at the start, centre or end, and distribution by spacing, between, around or evenly, with the spacers written into the generated code
- Give any part a fixed width and height, or let it fill the width or height offered — a size you set wins over the fill on that side, so a filling stack keeps the size you chose
- Mix a part's colour with another from the palette, and take it lighter or darker, with the resulting colour chain written into the code
- Style each part: text style, weight, design, italics, size, colour, background, padding, rotation, scale, offset, opacity, shadow, blur, animation, and Liquid Glass
- Shapes take their own corner radius and are either filled or drawn as an outline — solid, dashed or dotted, inside their bounds or over the edge — and gradients pick their two colours, angle and rounding; the generated code names all of it
- Read, copy and keep the generated SwiftUI
- Undo and redo through your edits, save named setups to a shelf, and follow build-along recipes (28 of them) step by step
- Check a build in light, dark or the system appearance, and at four text sizes, without leaving the screen
- Fill the preview with the build: one tap makes the root stack take the whole canvas, the way a screen does, instead of hugging its content in the middle
- A small code lab: write a supported slice of SwiftUI — stacks, containers, shapes, gradients, labels and buttons with their modifiers — see it render, and add it to the playground
- The code lab also says what the code makes, in a sentence, and names the modifiers it had to skip
- Save named snippets in the code lab, reopen, rename or delete them, and the last one you opened is there when you come back
- The playground splits into two columns on iPad and in landscape, so the preview, inspector and code stay in view

**Practice**
- Nine questions for every chapter — seventy-two in all — each with a live preview, four snippets, one correct answer and a one-line note on every choice
- A per-chapter challenge, a ten-question mixed run across every chapter, and a three-minute speed round
- Answers in multiple choice, with a one-line explanation on each
- Drill the chapters you were weakest at, in a shorter five-question run
- Review every question you missed, with your answer, the right one, and a link to the lesson
- Retry exactly the questions you missed, in the order they came up, and see how many you now get right
- Best scores kept separately for full runs, drills and speed rounds

**Progress and habit**
- Overall progress, per-chapter bars, challenges mastered, best streak, and a last-seven-days chart
- A weekly recap of the seven days behind you, with a suggestion drawn from your weakest chapter
- Badges for milestones, stored with the day each was crossed
- A streak screen with a month calendar of days you met your goal
- A daily goal of 1, 3 or 5 lessons, with a ring on the Learn screen and a short celebration when you reach it
- An optional daily practice reminder
- A one-field search across lessons, cheat sheet entries, example screens and your notes, which also answers a plain-language request such as "put text in the background" with the code and the entries behind it

**Settings**
- One gear at the top of the Learn screen opens Settings
- Appearance: system, light or dark, in one place
- Show the welcome tour on launch, or replay it, and turn haptic feedback off
- Turn the tip of the day and the daily challenge cards on or off
- Every choice is remembered the next time the app opens
- The daily goal and reminder, links to progress, badges and the notebook, a full reset, and the version

## Requirements

- iOS 26 or later (the app uses Liquid Glass and other recent APIs)
- Xcode 26 or later to build

## Run it

1. Clone the repository and open `SwiftUI Visual Guide.xcodeproj` in Xcode.
2. Choose your team under *Signing & Capabilities* for the app target.
3. Pick a simulator and press Run.

There are no third-party dependencies, no packages to resolve and no keys to enter.

Every view in the project previews on its own: every screen, component and demo carries a `#Preview` (the 115 demos are gathered file by file in one scrollable canvas each), and each preview calls `.previewStores()`, which hands it the progress, settings, notes and playground stores the app injects at launch, so nothing crashes in the preview canvas on a missing environment object.

## Project structure

```
SwiftUI Visual Guide.xcodeproj
SwiftUI Visual Guide/
  Content/     chapters, cheat sheet entries, modifiers, challenges, recipes
  Demos/       the live views behind lessons, modifiers and cheat sheet entries
  Models/      lesson and chapter models, stores, playground document
  Theme/       colours, surfaces and shared styling
  Utils/       key storage
  Views/       every screen, plus shared components
SwiftUI Visual GuideTests/   unit tests for the stores and the code lab parser
.github/workflows/ios.yml    builds the app and the tests on every push
```

## Tests and CI

The tests cover the playground's undo and nesting, the code lab parser, drill selection and the daily-goal maths, using Swift Testing. GitHub Actions builds the app and every test target on each push, so a broken build or test fails on GitHub rather than going unnoticed.
