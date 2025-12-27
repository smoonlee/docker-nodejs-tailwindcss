const express = require("express");
const path = require("path");

const app = express();
const port = Number.parseInt(process.env.PORT ?? "3000", 10);

const publicDir = path.join(__dirname, "..", "public");

app.use(express.static(publicDir));

app.get("/api/hello", (_req, res) => {
  res.json({ message: "Hello from Node.js!" });
});

app.get("/", (_req, res) => {
  res.sendFile(path.join(publicDir, "index.html"));
});

app.listen(port, () => {
  console.log(`Server listening on http://localhost:${port}`);
});
