# Regression

**Incident:** the app falls back to a file counter whenever `DATABASE_URL` is missing. If the
variable is dropped from the stack (a typo in compose, a renamed secret), `/visits` keeps
answering 200 and still counts up, so `test_visits_counts_up` in the given smoke suite stays
green while every visit is written to a file inside a container that is thrown away.

**Case it produced:** `test_visits_are_stored_in_postgres` (and `test_ready_uses_postgres`)
assert `store == "postgres"`, so losing the database turns the suite red instead of silently
passing.

**Required check:** a branch rule on `main` would require the check `qa (none) / qa` and
`qa (partner) / qa` from `pipeline-lab-03`. Those names come from the job names, so renaming the
`qa` job changes them and the rule has to be updated.
