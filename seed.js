require("dotenv").config();
const fs = require("fs");
const mysql = require("mysql2/promise");

async function runSeed() {
  try {
    const sql = fs.readFileSync("./sql/init.sql", "utf8");

    const connection = await mysql.createConnection({
      host: process.env.DB_HOST,
      user: process.env.DB_USER,
      password: process.env.DB_PASSWORD,
      port: process.env.DB_PORT || 3306,
      multipleStatements: true,
    });

    await connection.query(sql);
    console.log("Seed exécuté avec succès !");
    await connection.end();
  } catch (err) {
    console.error("Erreur seed :", err);
  }
}

runSeed();
