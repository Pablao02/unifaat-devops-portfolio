# Aula 07 - API de Reserva de Salas

## Objetivo
API REST para cadastro de salas e gerenciamento de reservas.

## Tecnologias
- Node.js
- Express 5
- JavaScript
- Armazenamento em memória

## Execução
npm install
npm start

## Endpoints
- GET /health
- POST /salas
- GET /salas
- POST /reservas
- GET /reservas?funcionario=NOME
- DELETE /reservas/:id

## Regras
- A sala precisa existir.
- O horário inicial deve ser anterior ao final.
- Reservas sobrepostas na mesma sala são bloqueadas.
- Conflitos retornam HTTP 409.

## Testes realizados
- Health check: aprovado.
- Cadastro e listagem de salas: aprovados.
- Criação e consulta de reservas: aprovadas.
- Conflito de horário (409): aprovado.
- Cancelamento: aprovado.
- Consulta após cancelamento: lista vazia.

## Limitação
Os dados ficam em memória e são perdidos ao reiniciar o servidor.
