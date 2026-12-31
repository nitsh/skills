# Contributing

## Add or change a skill

1. Prefer improving an existing skill over adding a new one.
2. Create `skills/<name>/SKILL.md` with Agent Skills frontmatter.
3. Keep `name` identical to the directory name.
4. Write a description that says what the skill does, when to use it, and when to skip it.
5. Keep `SKILL.md` concise. Put longer examples in `references/` or repository `examples/`.
6. Add or update a behavioural evaluation in `tests/evaluations/`.
7. Run `python3 scripts/validate.py` and `python3 scripts/privacy_scan.py`.

## Authoring rules

- Use plain Markdown.
- Keep activation conservative.
- Do not require a vendor-specific tool.
- Do not include personal, employer, client, or project-specific information.
- Use fictional examples such as a document editor or inventory service.

## Promote a project learning

Follow `skills/knowledge-compounding/SKILL.md`. Do not copy project instructions into this repository. Promotion requires an explicit request, generalisation, privacy inspection, and validation.

## Update the adopted upstream skill

Follow `docs/skill-selection.md`. Preserve upstream license and attribution files.
