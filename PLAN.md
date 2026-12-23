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
- The story must make the town and supporting cast feel alive independently of Elias.
- Choices should be emotionally legible but rarely have a cleanly correct answer.
- Inspiration is drawn from character-driven works such as Night in the Woods, Pentiment, and Kentucky Route Zero at the level of craft principles only; no borrowed plots or characters.

## Narrative expansion — active priority
This is the most important current story milestone. It deepens the original opening without changing the game's identity.
- Add supporting characters with independent goals, contradictions, flaws, and lives beyond Elias.
- Make choices echo into later scenes through remembered flags, relationship values, and altered dialogue.
- Reveal family history through ordinary objects and conflicting recollections rather than twist-driven exposition.
- Balance grief and loneliness with humour, warmth, appetite, awkwardness, and small pleasures.
- Keep stakes intimate and believable; do not manufacture crime, conspiracy, or catastrophe to force momentum.
- Maintain a story bible as the source of truth for character continuity, motifs, long-running threads, and narrative rules.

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
- Narrative expansion started: added `STORY_BIBLE.md` and an eight-scene second-day sequence.
- New story threads: Mara's possible move and independent plans; the mother's ordinary grief and a small list left by Elias's father; Elias's tendency to confuse avoidance with kindness; work responsibilities and boundaries; upstairs neighbour Mrs. Varga and her granddaughter's possible visit. A small act of help can return later as food at Elias's door, while absence still allows the neighbour's life to continue off-screen.
- Choices from the first day now condition selected second-day lines. New choices also update relationship and personal-state values.
- Validation passed on commit `5562d6a`: GitHub Actions imported the project in Godot 4.3, completed the headless project validation, ran the automated story graph test, exported the Android APK, and uploaded the artifact. The current story has 16 scenes and 39 choice links, with no missing destinations. Physical-device playtesting remains outstanding.
- Android APK successfully built by GitHub Actions on commit ba6533e. The workflow imported the Godot project, exported the APK, verified the ZIP contents, inspected the Android package metadata, and uploaded the artifact.
- Latest story-integrity-validated APK: 24,153,582 bytes; SHA256 `b2dd8940926eb8de45a2fff1578e50a511f2437a889f263a25aa16e8a383bbc1`. Package ID `com.gackiston.theordinaryhours`; version 0.1.0; Android target SDK 34; ARM64 build. This is a debug build for testing, not a store release.
- Root cause of the earlier export block was missing ETC2/ASTC texture import support. Enabled `rendering/textures/vram_compression/import_etc2_astc=true` for Android.

## Exit criteria for milestone 1
Project opens in Godot 4, main scene runs, choices update state, save/load works, and the opening day can be completed without dead ends.
