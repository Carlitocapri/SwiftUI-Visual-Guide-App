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
- Seven chapters, from foundations to a *Beyond the basics* chapter on custom layout, preferences, `Canvas`, matched geometry, `Gauge` and `ShareLink`
- Every lesson is one live example with sliders, toggles and text fields, plus code that rewrites itself
- A light/dark split preview to see semantic colours adapt side by side
- Bookmark lessons, keep per-lesson notes, and mark lessons learned

**Modifiers**
- 66 modifiers shown before and after, side by side, with their own controls
- Filter by category or search the library

**Cheat sheet**
- Around 190 entries across twelve categories, including iOS 26 and advanced SwiftUI
- Each entry has its signature, a one-line note, a live example, and a link to the lesson that teaches it
- Star entries and filter to your favourites
- Open any entry live, expand it in place, or study the sheet as flash cards with multiple-choice answers

**Playground**
- Build a view from parts — stacks, shapes, text, images, spacers, drawings — nested as deep as you like
- Style each part: text style, weight, design, italics, size, colour, background, padding, rotation, scale, offset, opacity, animation, and Liquid Glass
- Shapes take their own corner radius and can be filled or drawn as outlines
- Read, copy and keep the generated SwiftUI
- Undo and redo through your edits, save named setups to a shelf, and follow build-along recipes (23 of them) step by step
- A small code lab: write a supported slice of SwiftUI, see it render, and add it to the playground

**Practice**
- A per-chapter challenge, and a ten-question mixed run across every chapter
- Answers in multiple choice, with a one-line explanation on each
- Drill the chapters you were weakest at, in a shorter five-question run
- Review every question you missed, with your answer, the right one, and a link to the lesson
- Best scores kept separately for full runs and drills

**Progress and habit**
- Overall progress, per-chapter bars, challenges mastered, best streak, and a last-seven-days chart
- A streak screen with a month calendar of days you met your goal
- A daily goal of 1, 3 or 5 lessons, with a ring on the Learn screen and a short celebration when you reach it
- An optional daily practice reminder
- A one-field search across lessons, cheat sheet entries, example screens and your notes

## Requirements

- iOS 26 or later (the app uses Liquid Glass and other recent APIs)
- Xcode 26 or later to build

## Run it

1. Clone the repository and open `SwiftUI Visual Guide.xcodeproj` in Xcode.
2. Choose your team under *Signing & Capabilities* for the app target.
3. Pick a simulator and press Run.

There are no third-party dependencies, no packages to resolve and no keys to enter.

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
