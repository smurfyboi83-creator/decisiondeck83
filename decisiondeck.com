decisiondeck/
 ├── index.html
 ├── style.css
 └── script.js
   <!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>DecisionDeck – Stop Overthinking</title>
  <link rel="stylesheet" href="style.css" />
</head>
<body>

  <header>
    <h1>DecisionDeck</h1>
    <p>Stop overthinking. Make confident decisions in 5 minutes.</p>
  </header>

  <main>
    <div class="card">
      <h2>Decision Assistant</h2>

      <label>What decision are you trying to make?</label>
      <input type="text" id="decisionInput" placeholder="e.g. Should I quit my job?" />

      <h3>Rate each factor (1–10)</h3>

      <label>Potential Benefits</label>
      <input type="number" id="benefits" min="1" max="10" />

      <label>Potential Risks</label>
      <input type="number" id="risks" min="1" max="10" />

      <label>Emotional Alignment (Gut Feeling)</label>
      <input type="number" id="emotion" min="1" max="10" />

      <label>Long-Term Growth Impact</label>
      <input type="number" id="growth" min="1" max="10" />

      <button onclick="calculateDecision()">Get Recommendation</button>

      <div id="result"></div>
    </div>
  </main>

  <footer>
    <p>© 2026 DecisionDeck</p>
  </footer>

  <script src="script.js"></script>
</body>
</html>
body {
  font-family: Arial, sans-serif;
  background: linear-gradient(135deg, #1f2937, #111827);
  color: white;
  margin: 0;
  padding: 0;
}

header {
  text-align: center;
  padding: 40px 20px;
}

main {
  display: flex;
  justify-content: center;
  padding: 20px;
}

.card {
  background: #1e293b;
  padding: 30px;
  border-radius: 12px;
  width: 400px;
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.5);
}

input {
  width: 100%;
  padding: 8px;
  margin-bottom: 15px;
  border-radius: 6px;
  border: none;
}

button {
  width: 100%;
  padding: 12px;
  background: #6366f1;
  border: none;
  border-radius: 6px;
  color: white;
  font-size: 16px;
  cursor: pointer;
}

button:hover {
  background: #4f46e5;
}

#result {
  margin-top: 20px;
  font-weight: bold;
  font-size: 18px;
  text-align: center;
}

footer {
  text-align: center;
  padding: 20px;
  opacity: 0.6;
}
function calculateDecision() {
  const decision = document.getElementById("decisionInput").value;
  const benefits = parseInt(document.getElementById("benefits").value) || 0;
  const risks = parseInt(document.getElementById("risks").value) || 0;
  const emotion = parseInt(document.getElementById("emotion").value) || 0;
  const growth = parseInt(document.getElementById("growth").value) || 0;

  if (!decision) {
    document.getElementById("result").innerText = "Please describe your decision.";
    return;
  }

  // Weighted scoring formula
  const score = (benefits * 1.5 + emotion * 1.2 + growth * 1.3) - (risks * 1.4);

  let recommendation = "";

  if (score >= 15) {
    recommendation = "Strong Yes – This looks like a high-upside move.";
  } else if (score >= 5) {
    recommendation = "Leaning Yes – Likely worth pursuing.";
  } else if (score >= -5) {
    recommendation = "Unclear – Gather more information.";
  } else {
    recommendation = "Leaning No – Risks outweigh benefits.";
  }

  document.getElementById("result").innerText =
    `Decision: ${decision}
Score: ${score.toFixed(1)}
Recommendation: ${recommendation}`;
}
