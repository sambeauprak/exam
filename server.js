require("dotenv").config();
const path = require("path");
const express = require("express");
const db = require("./db");

const app = express();
app.use(express.json());
app.use(express.static(path.join(__dirname, "public")));

app.get("/api/student", async (req, res) => {
  const email = (req.query.email || "").trim().toLowerCase();

  if (!email.endsWith("@laplateforme.io")) {
    return res.status(400).json({ error: "Email laplateforme.io requis." });
  }

  try {
    const [rows] = await db.query(
      "SELECT name FROM students WHERE email = ? LIMIT 1",
      [email]
    );

    if (rows.length === 0) {
      return res.status(404).json({ error: "Étudiant non trouvé." });
    }

    return res.json({ name: rows[0].name });
  } catch (err) {
    console.error(err);
    return res.status(500).json({ error: "Erreur serveur / DB." });
  }
});

const port = process.env.PORT || 3000;
app.listen(port, () => {
  console.log(`Server running: http://localhost:${port}`);
});
