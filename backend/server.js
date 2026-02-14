require("dotenv").config();
const express = require("express");
const cors = require("cors");
const db = require("./db");


const app = express();

app.use(cors());
app.use(express.json());

app.get("/", (req, res) => {
  res.send("Backend running & MySQL connected ✅");
});

/* Insert Data */
app.post("/users", async (req, res) => {
  const { name, email } = req.body;

  try {
    const [result] = await db.execute(
      "INSERT INTO users (name, email) VALUES (?, ?)",
      [name, email]
    );

    res.json({ message: "User added", id: result.insertId });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

/* Get All Users */
app.get("/users", async (req, res) => {
  try {
    const [rows] = await db.execute(
      "SELECT * FROM users ORDER BY id DESC"
    );
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.listen(process.env.PORT, () => {
  console.log("🚀 Server running on port " + process.env.PORT);
});
