# Caching — cold vs warm

Both runs are `pipeline-lab-03` on branch `lab-03`, same Dockerfile and same requirements.

| run | URL | total duration |
|---|---|---|
| cold — no caches in the repository yet | https://github.com/YelyzavetaZahorulko/catshop-labs/actions/runs/46497271220 | 2m 35s (155 s) |
| warm — pip cache and layer cache restored | https://github.com/YelyzavetaZahorulko/catshop-labs/actions/runs/46497862009 | 1m 23s (83 s) |

**Saved: 72 s per run, 46% faster.**

Caches used:

- dependency cache: `actions/cache` on `~/.cache/pip`, key
  `pip-<os>-py<version>-<hashFiles(requirements*.txt)>`, with `restore-keys` falling back to
  `pip-<os>-py<version>-`
- layer cache: `docker/build-push-action` with `cache-from: type=gha` and
  `cache-to: type=gha,mode=max`, scoped by image name
