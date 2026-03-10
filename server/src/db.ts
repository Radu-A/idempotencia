import { Pool } from "pg";
import dotenv from "dotenv";
import path from "path";
import { error } from "console";

dotenv.config({ path: path.resolve(__dirname, "../.env") });

export const pool = new Pool({
  user: process.env.DB_USER,
  host: process.env.DB_HOST,
  database: process.env.DB_NAME,
  password: process.env.DB_PASSWORD,
  port: Number(process.env.DB_PORT || 5432),
});

pool.on("error", (err) => {
  error("Unespected pool error of Postgres", err);
});
