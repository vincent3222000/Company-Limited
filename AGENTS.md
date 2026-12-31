# Project Instructions

## Design Skill (`huashu-design`)

This repository includes the `huashu-design` skill (v4.1.1) at `.agents/skills/huashu-design/`.

- Whenever a task involves creating visual deliverables — HTML prototypes, landing pages, slide decks, editable PPTX, infographics, PDFs, or animations — load and follow `.agents/skills/huashu-design/SKILL.md`.
- Note: Use the project-local path `.agents/skills/huashu-design` wherever the skill docs reference `${CLAUDE_SKILL_DIR}` or `$HD`.
- For PDF/PPTX export or Playwright-based checks in a fresh VM, run:
  ```bash
  bash scripts/setup-huashu-design.sh
  ```
- Keep production backend/API work separate; `huashu-design` is for visual/design deliverables and interactive frontend prototypes.
