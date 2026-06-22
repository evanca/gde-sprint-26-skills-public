# Lavender Boutique — workspace (starter)

A small **Flutter web** boutique (catalog + cart) for the codelab *Package
Ad-Hoc Expertise as a Directory-Based Skill*. This is your working directory.

```bash
flutter pub get
flutter analyze      # No issues found!
flutter test         # 2 tests pass — test/catalog_screen_test.dart
```

The app ships **one** example widget test (`test/catalog_screen_test.dart`) and
the `CartScreen` has none. In the codelab you write a directory-based
`.agents/skills/add-widget-tests/` skill, then activate it to generate the
`CartScreen` test:

- **Main path (SDK):** `python run_agent.py "Add widget tests for the CartScreen."`
  — the agent discovers the skill via `skills_paths` and activates it.
- **Alternative (Antigravity 2.0 app):** ask the built-in skill-creator to
  "Create a skill called add-widget-tests…".

`run_agent.py` is the SDK runner (needs `google-antigravity` + credentials). The
completed end state is in `../reference/`.
