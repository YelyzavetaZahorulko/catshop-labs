# Drift

Run: https://github.com/YelyzavetaZahorulko/catshop-labs/actions/runs/49002207547 (step "drift, and the plan that notices it")

## What I broke

`web-0` was stopped through the Docker API, not through Terraform:

```
stopping web-0 behind Terraform's back
```

The state still said `docker_container.web[0]` was running.

## What the URL did meanwhile

I polled `https://grizik.tech/YelyzavetaZahorulko/whoami` once a second during the run.
From 19:13:14 to 19:13:40 (Kyiv) every answer was `200` and every one came from `web-1`
(33 of 33 requests, no errors). Before and after, `web-0` and `web-1` alternate.

The proxy kept answering because of two lines in `nginx.conf.tftpl`:

```
proxy_connect_timeout 1s;
proxy_next_upstream error timeout http_502 http_503;
```

A stopped container refuses the connection at once, so nginx retries the same request on the
other copy instead of returning the error.

## What plan said

```
# docker_container.web[0] will be created
Plan: 1 to add, 0 to change, 0 to destroy.
```

Exit code 2. Only `web[0]` — not the network, the volume, the database, `web[1]` or the proxy.

## What apply did

```
docker_container.web[0]: Creating...
docker_container.web[0]: Creation complete after 4s
Apply complete! Resources: 1 added, 0 changed, 0 destroyed.
```

After that `/whoami` returned `web-0` and `web-1` again.

## Why Terraform knew

Before planning, Terraform refreshes every resource in the state by asking the Docker API about
its id. `web[0]` came back as not running while the configuration says `must_run = true`, so
the provider dropped it from the refreshed state and the plan had to create it again. Every
other resource was looked up the same way and matched, which is why the plan touched one
resource and not four.

## If I had deleted the state instead

Terraform would believe nothing exists and plan to create all 9 resources. The apply would then
fail on names that are already taken (`catshop` network, `db`, `web-0`, `web-1`, `proxy`),
because the containers are still there — the state is the only thing that connects them to
this configuration.
