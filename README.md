# Full-Stack DevOps Demo

Stack:
- Frontend: React + Vite
- Backend: Spring Boot + Java 17
- Database: PostgreSQL
- Local: Docker Compose
- Cloud target: AWS ECS Fargate + RDS
- CI/CD: GitHub Actions
- Infrastructure: Terraform

## Local
1. Copy `.env.example` to `.env`
2. Run `docker compose --env-file .env up --build`
3. Open http://localhost:3000

Frontend calls backend through `/api`.
Backend health: http://localhost:8080/api/health

## Environment model
- `develop` branch -> dev
- `staging` branch -> stage
- `main` branch -> prod

Keep secrets in GitHub Environments / AWS Secrets Manager. Never commit `.env`.
