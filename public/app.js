const form = document.getElementById("form");
const emailInput = document.getElementById("email");
const resultDiv = document.getElementById("result");

function boomConfetti() {
  const duration = 1500;
  const end = Date.now() + duration;

  (function frame() {
    confetti({
      particleCount: 6,
      spread: 80,
      origin: { y: 0.6 },
    });
    if (Date.now() < end) requestAnimationFrame(frame);
  })();
}

form.addEventListener("submit", async (e) => {
  e.preventDefault();
  resultDiv.textContent = "";
  resultDiv.className = "result";

  const email = emailInput.value.trim().toLowerCase();

  try {
    const res = await fetch(`/api/student?email=${encodeURIComponent(email)}`);
    const data = await res.json();

    if (!res.ok) {
      resultDiv.textContent = data.error || "Erreur.";
      resultDiv.classList.add("error");
      return;
    }

    resultDiv.textContent = `Bravo ${data.name}, t'as réussi !`;
    resultDiv.classList.add("success");
    boomConfetti();
  } catch (err) {
    resultDiv.textContent = "Impossible de contacter le serveur.";
    resultDiv.classList.add("error");
  }
});
