# python examples/python.py   (pip install requests; set TAKEHOME_API_KEY — a free key is 500 calls a month)
import os
import requests

res = requests.post(
    "https://api.takehomeapi.com/v1/take-home",
    headers={"X-API-Key": os.environ["TAKEHOME_API_KEY"]},
    json={"grossSalary": 45000, "studentLoans": ["plan2"], "pension": {"percent": 5, "method": "salary_sacrifice"}},
    timeout=10,
)
res.raise_for_status()
data = res.json()["data"]
print(f"Net pay: £{data['netPay']['monthly']}/month (£{data['netPay']['annual']}/year)")
print(f"Marginal rate: {round(data['marginalRate'] * 100)}%")
print("Sources:", ", ".join(data["sources"]))
