# Package Ad-Hoc Expertise as a Directory-Based Skill

**In this codelab you package a repeatable task as a directory-based SKILL.md and drive an Antigravity SDK agent to use it on demand**, discovering the skill via skills_paths and activating it to generate Flutter widget tests — portable, reusable expertise with no server and no ongoing runtime.

Capture a repeatable procedure as a portable **`SKILL.md`** package under
`.agents/skills/`, then drive an **Antigravity SDK** agent that discovers it via
`skills_paths` and **activates it on demand** — here, generating a Flutter widget
test for a small boutique web app. No server, no standing runtime. The Antigravity
2.0 app's built-in skill-creator is included as an alternative path.

**▶️ Start the codelab:** https://happycode.studio/gde-sprint-26-skills-public/

## What you'll build

A small Flutter web boutique, plus an `add-widget-tests` skill an agent spins up
on demand to test its screens:

![The Lavender Boutique storefront — the Flutter web app whose widget tests the directory-based skill generates](./boutique-skill-bar/img/aac3a30ef878c352.png)

## Get the starter files

This repo also hosts the published codelab. Pull down just the `workspace/`
folder with a sparse checkout — that folder is your working directory:

```bash
git clone --no-checkout --depth 1 https://github.com/evanca/gde-sprint-26-skills-public.git
cd gde-sprint-26-skills-public
git sparse-checkout init --cone
git sparse-checkout set workspace
git checkout
cd workspace
flutter pub get
```

- `workspace/` — the Flutter boutique app (your working directory): a catalog and
  cart, one example widget test, and `run_agent.py` (the SDK runner). You write a
  `.agents/skills/add-widget-tests/` skill and activate it to generate the
  `CartScreen` test.
- [`reference/`](./reference) — the completed end state (the skill + the generated
  test), for comparison.

The app and its tests run locally with `flutter test` — no agent run needed to
verify the result. Activating the skill via the SDK needs `google-antigravity`
and credentials (a Gemini API key, or a Google Cloud project via Vertex AI).

Follow the [codelab](https://happycode.studio/gde-sprint-26-skills-public/) from
here.

---

Google Cloud credits were provided for this project as part of the Agentic Architect Sprint 2026.

#AgenticArchitect #GoogleAntigravity
