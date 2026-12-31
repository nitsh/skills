# Evaluation status

| Check | Type | Status |
| --- | --- | --- |
| Skill structure, frontmatter, unique names, internal links | Executable | Run `python3 scripts/validate.py` |
| Privacy and sensitive-information scan | Executable | Run `python3 scripts/privacy_scan.py` |
| Isolated install, update, list, uninstall, conflict, idempotence | Executable | Run `bash scripts/test-install.sh` |
| Behavioural scenarios 01-15 | Manual review specification | Not executed against a live agent in this setup |

Do not treat the behavioural scenarios as passed agent evaluations until they have been run and reviewed.
