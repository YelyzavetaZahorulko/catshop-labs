# Concurrency

```yaml
concurrency:
  group: ${{ github.workflow }}-${{ github.ref }}
  cancel-in-progress: ${{ github.ref != 'refs/heads/main' }}
```

| run | commit | result |
|---|---|---|
| cancelled | `62682e5` QA matrix, own scenarios, publish gated by QA | https://github.com/YelyzavetaZahorulko/catshop-labs/actions/runs/46508312604 |
| replaced it | `751355c` CONCURRENCY.md draft, pushed ~25 s later | https://github.com/YelyzavetaZahorulko/catshop-labs/actions/runs/46508391695 |

**What was cancelled:** the whole `pipeline-lab-03` run for `62682e5` on `lab-03`, while it was
still building. The newer commit on the same branch started a run in the same group.

**Why that was safe:** it is a branch build. Its image is tagged `sha-<commit>`, nothing outside
the run uses that tag, and `published.txt` is only written after QA passes — so a run cut off
halfway can at worst leave an unused image in the registry, never a half-published digest that
someone reads. The newer commit contains everything the old one did.

**Where it would not be safe:** on `main`, where a cancelled run could stop between pushing the
image and recording it. That is why `cancel-in-progress` is false for `refs/heads/main`: runs there
queue instead of being killed.
