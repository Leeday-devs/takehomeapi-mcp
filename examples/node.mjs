// node examples/node.mjs   (Node 18+; set TAKEHOME_API_KEY — a free key is 500 calls a month)
const res = await fetch("https://api.takehomeapi.com/v1/take-home", {
  method: "POST",
  headers: { "Content-Type": "application/json", "X-API-Key": process.env.TAKEHOME_API_KEY },
  body: JSON.stringify({ grossSalary: 45000, studentLoans: ["plan2"], pension: { percent: 5, method: "salary_sacrifice" } }),
});
if (!res.ok) throw new Error(`${res.status}: ${await res.text()}`);
const { data } = await res.json();
console.log(`Net pay: £${data.netPay.monthly}/month (£${data.netPay.annual}/year)`);
console.log(`Marginal rate: ${Math.round(data.marginalRate * 100)}%`);
console.log("Sources:", data.sources.join(", "));
