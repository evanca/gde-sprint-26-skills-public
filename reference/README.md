# Lavender Boutique — reference (completed)

The end state of the codelab *Package Ad-Hoc Expertise as a Directory-Based
Skill*: the boutique app, the skill, and the test the skill generates.

```bash
flutter pub get
flutter analyze      # No issues found!
flutter test         # 6 tests pass — catalog + cart screens
```

- `.agents/skills/add-widget-tests/SKILL.md` — the directory-based skill (the
  `description` is the trigger phrase the agent matches on).
- `test/cart_screen_test.dart` — the test the skill produces when activated (this
  copy is the **real SDK-agent output** from `run_agent.py`).
- `run_agent.py` — the SDK runner: `LocalAgentConfig(skills_paths=[...])`.
