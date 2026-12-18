# Queries

Taken on 18 Dec, 20:33 Kyiv, after about 1270 requests to each environment. In integration I also
called `/cats?page=abc`, which answers 500.

## 1. Error rate by environment

```promql
sum by (env) (rate(app_errors_total{student="YelyzavetaZahorulko"}[5m]))
  / sum by (env) (rate(app_requests_total{student="YelyzavetaZahorulko"}[5m]))
```

```
integration  0.149
prod         0
```

Totals at that moment: 215 errors of 1271 requests in integration (17%), 0 of 1279 in prod.

## 2. p95 latency

```promql
histogram_quantile(0.95,
  sum by (le, env) (rate(app_request_seconds_bucket{student="YelyzavetaZahorulko"}[5m])))
```

```
integration  0.0250 s
prod         0.0237 s
```

Both are at the top of the 10-25 ms bucket, so the difference comes from the bucket boundaries.

## 3. Which environment uses the database counter more?

Share of requests that go to `/visits`:

```promql
sum by (env) (rate(app_requests_total{student="YelyzavetaZahorulko",route="/visits"}[5m]))
  / sum by (env) (rate(app_requests_total{student="YelyzavetaZahorulko"}[5m]))
```

```
integration  0.347
prod         0.184
```
