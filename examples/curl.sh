#!/usr/bin/env bash
# Free key (500 calls a month) at https://takehomeapi.com/pricing, then: export TAKEHOME_API_KEY=thk_live_...

# Rates for a tax year (free, no key)
curl "https://api.takehomeapi.com/v1/rates?taxYear=2026-27"

# Take-home pay for one salary
curl -X POST https://api.takehomeapi.com/v1/take-home \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $TAKEHOME_API_KEY" \
  -d '{ "grossSalary": 60000, "region": "scotland", "studentLoans": ["plan2"] }'

# Compare scenarios: current salary vs a pay rise with more pension
curl -X POST https://api.takehomeapi.com/v1/compare \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $TAKEHOME_API_KEY" \
  -d '{ "scenarios": [
        { "grossSalary": 55000 },
        { "grossSalary": 60000, "pension": { "percent": 8, "method": "salary_sacrifice" } }
      ] }'
