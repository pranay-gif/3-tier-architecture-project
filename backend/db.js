require("dotenv").config();
const mysql = require("mysql2/promise");


const pool = mysql.createPool({
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
  port: process.env.DB_PORT,
});

async function checkConnection() {
  try {
    const connection = await pool.getConnection();
    console.log("✅ Database Connected Successfully");
    connection.release();
  } catch (err) {
    console.error("❌ Database Connection Failed:", err.message);
  }
}

checkConnection();

module.exports = pool;
