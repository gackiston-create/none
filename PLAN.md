# Project Plan — The Ordinary Hours

## Vision
A choice-driven, psychologically grounded life story about an ordinary person. The player follows a private life rather than saving the world or solving a mandatory crime. Choices shape relationships, self-respect, avoidance, and the protagonist's understanding of himself.

## Creative direction
- Setting: fictional northern European town, 1976.
- Protagonist: Elias Voss, 31, an ordinary accounts clerk.
- Tone: intimate, observant, restrained, melancholic, humane.
- Themes: routine, loneliness, family, intimacy, regret, identity, self-deception, small acts of courage.
- Narrative rule: the player learns what Elias knows; no arbitrary dramatic-ironical reveals.
- Politics and conspiracies remain background texture, never the main plot.

## Milestones
1. Playable vertical slice — Godot 4 project, text-first interface, opening chapter, meaningful choices, tracked traits/relationships, save/load, restart, and a clear slice ending.
2. Life simulation — time, money, energy, routines, recurring characters, relationship memory, consequences between days.
3. Narrative expansion — multiple chapters, personal histories revealed through play, branching scenes, optional conversations, distinct outcomes.
4. Presentation polish — typography, ambience, transitions, accessibility, responsive layouts, audio, and selective illustrations.
5. Quality pass — test branches, save compatibility, edge cases, performance, Android/Windows export configuration, and player instructions.

## Current status
- Repository inspected: initial README only; default branch main; write permission confirmed.
- Engine selected: Godot 4, UI-first.
- Target delivery: Android phone APK built by GitHub Actions; portrait layout and ARM64-only package to avoid unnecessary APK size.
- Milestone 1 files committed: Godot project, opening-day narrative, choice/state tracking, save/load/restart, and validation workflow.
- Desktop/headless validation passed earlier. Android export preset and APK workflow are now committed; APK build and package validation are pending.

## Exit criteria for milestone 1
Project opens in Godot 4, main scene runs, choices update state, save/load works, and the opening day can be completed without dead ends.
