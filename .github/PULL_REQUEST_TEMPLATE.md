## What and why

<!-- What does this change, and why? Link the issue if there is one. -->

## Checklist

- [ ] Every commit follows [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) (`feat:`, `fix:`, `docs:` ...); the changelog is built from them
- [ ] `bash tests/selftest.sh`, `bash tests/e2e.sh` and `shellcheck -x bingedl tests/*.sh scripts/*.sh` pass
- [ ] Works on bash 3.2 (macOS): no `set -u`, associative arrays, `mapfile`, `${var,,}`, `wait -n`
- [ ] `CHANGELOG.md` and `VERSION` are not edited by hand (the Release workflow does it)
