import { Pool } from "pg";

const pool = new Pool({
  host: process.env.DB_HOST || "localhost",
  user: process.env.DB_USER || "postgres",
  password: process.env.DB_PASS || "123455",
  database: process.env.DB_NAME || "tasksdb",
  port: 5432,
});

export default pool;