const express = require("express");
const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());

const salas = [];
const reservas = [];
let proximoIdSala = 1;
let proximoIdReserva = 1;

app.get("/health", (req, res) => {
  res.json({ status: "healthy" });
});

app.post("/salas", (req, res) => {
  const { nome } = req.body;
  if (!nome || !nome.trim()) {
    return res.status(400).json({ erro: "Nome da sala é obrigatório." });
  }

  const sala = { id: proximoIdSala++, nome: nome.trim() };
  salas.push(sala);
  res.status(201).json(sala);
});

app.get("/salas", (req, res) => {
  res.json(salas);
});

app.post("/reservas", (req, res) => {
  const { salaId, funcionario, inicio, fim } = req.body;

  if (!salaId || !funcionario || !inicio || !fim) {
    return res.status(400).json({
      erro: "Informe salaId, funcionario, inicio e fim."
    });
  }

  const sala = salas.find(s => s.id === Number(salaId));
  if (!sala) {
    return res.status(404).json({ erro: "Sala não encontrada." });
  }

  const dataInicio = new Date(inicio);
  const dataFim = new Date(fim);

  if (Number.isNaN(dataInicio.getTime()) ||
      Number.isNaN(dataFim.getTime()) ||
      dataInicio >= dataFim) {
    return res.status(400).json({ erro: "Horário inválido." });
  }

  const conflito = reservas.some(r =>
    r.salaId === sala.id &&
    dataInicio < new Date(r.fim) &&
    dataFim > new Date(r.inicio)
  );

  if (conflito) {
    return res.status(409).json({
      erro: "Já existe uma reserva para esta sala nesse horário."
    });
  }

  const reserva = {
    id: proximoIdReserva++,
    salaId: sala.id,
    sala: sala.nome,
    funcionario: funcionario.trim(),
    inicio: dataInicio.toISOString(),
    fim: dataFim.toISOString()
  };

  reservas.push(reserva);
  res.status(201).json(reserva);
});

app.delete("/reservas/:id", (req, res) => {
  const index = reservas.findIndex(r => r.id === Number(req.params.id));

  if (index === -1) {
    return res.status(404).json({ erro: "Reserva não encontrada." });
  }

  const removida = reservas.splice(index, 1)[0];
  res.json({ mensagem: "Reserva cancelada.", reserva: removida });
});

app.get("/reservas", (req, res) => {
  const { funcionario } = req.query;

  if (!funcionario) {
    return res.json(reservas);
  }

  const resultado = reservas.filter(r =>
    r.funcionario.toLowerCase() === funcionario.toLowerCase()
  );

  res.json(resultado);
});

if (require.main === module) {
  app.listen(PORT, "0.0.0.0", () => {
    console.log(`API de Reserva de Salas rodando na porta ${PORT}`);
  });
}

module.exports = app;
