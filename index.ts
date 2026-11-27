import { Elysia } from "elysia";

const app = new Elysia()
  .get("/", () => ({
    message: "Backend CI/CD Sandbox is running"
  }))
  .get("/health", () => ({
    status: "healthy"
  }))
  .listen({
    port: 3333,
    hostname: "0.0.0.0"
  });

console.log("Backend API running on port 3333");