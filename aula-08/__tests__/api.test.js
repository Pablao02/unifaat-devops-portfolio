const request = require("supertest");
const app = require("../index");

describe("TechNova API", () => {
  test("GET / deve retornar mensagem de funcionamento", async () => {
    const response = await request(app).get("/");

    expect(response.status).toBe(200);
    expect(response.body).toEqual({
      message: "TechNova API funcionando!",
      status: "online"
    });
  });

  test("GET /health deve retornar healthy", async () => {
    const response = await request(app).get("/health");

    expect(response.status).toBe(200);
    expect(response.body).toEqual({
      status: "healthy"
    });
  });

  test("GET /health deve retornar JSON", async () => {
    const response = await request(app).get("/health");

    expect(response.headers["content-type"]).toMatch(/application\/json/);
  });
});
