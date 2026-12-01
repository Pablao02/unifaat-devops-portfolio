const express = require("express");

const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());

app.get("/", (req, res) => {
  res.json({
    message: "TechNova API funcionando!",
    status: "online"
  });
});

app.get("/health", (req, res) => {
  res.json({
    status: "healthy"
  });
});

module.exports = app;

if (require.main === module) {
  app.listen(PORT, "0.0.0.0", () => {
    console.log(`TechNova API rodando na porta ${PORT}`);
  });
}
