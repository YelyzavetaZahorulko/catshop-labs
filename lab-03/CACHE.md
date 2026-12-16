# Caching — cold vs warm

Both runs are `pipeline-lab-03` on branch `lab-03`, same Dockerfile and same requirements.

| run | URL | total duration |
|---|---|---|
| cold — no caches in the repository yet | https://github.com/YelyzavetaZahorulko/catshop-labs/actions/runs/46497271220 | 2m 35s (155 s) |
| warm — pip cache and layer cache restored | https://github.com/YelyzavetaZahorulko/catshop-labs/actions/runs/46497862009 | 1m 23s (83 s) |

**Saved: 72 s per run, 46% faster.**

Where the time went (seconds, from the jobs API):

| step | cold | warm | saved |
|---|---|---|---|
| `build` job · Build and push | 70 | 5 | 65 — layer cache |
| `build` job · whole job | 89 | 24 | 65 |
| `test` job · install dependencies | 7 | 3 | 4 — pip cache |
| `test` job · whole job | 16 | 10 | 6 |
| `qa` job · whole job (not cached) | 38 | 36 | 2 |

The layer cache did almost all the work: on the warm run every Dockerfile step is `CACHED`,
including `pip install` inside the image. The pip cache saves only a few seconds, because the
three wheels download quickly anyway.

Caches used:

- dependency cache: `actions/cache` on `~/.cache/pip`, key
  `pip-<os>-py<version>-<hashFiles(requirements*.txt)>`, with `restore-keys` falling back to
  `pip-<os>-py<version>-`
- layer cache: `docker/build-push-action` with `cache-from: type=gha` and
  `cache-to: type=gha,mode=max`, scoped by image name
