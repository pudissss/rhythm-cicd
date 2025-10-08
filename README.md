# Rhythm Actions - Multi-Repo Orchestration

This repository orchestrates the deployment of the Rhythm music application by combining the frontend and backend repositories into a unified deployment.

## Architecture

```
┌─────────────────┐    ┌─────────────────┐
│   Frontend Repo │    │   Backend Repo  │
│   (React/Vite)  │    │  (Spring Boot)  │
└─────────┬───────┘    └─────────┬───────┘
          │                      │
          └──────────┬───────────┘
                     │
          ┌─────────────────┐
          │  Actions Repo   │
          │ (This Repo)     │
          │ - Dockerfiles   │
          │ - docker-compose│
          │ - CI/CD         │
          └─────────────────┘
```

## Setup Instructions

### 1. Repository Structure

This `Rhythm/actions` folder orchestrates:
- **Frontend**: [https://github.com/pudissss/rhythmfront.git](https://github.com/pudissss/rhythmfront.git)
- **Backend**: [https://github.com/pudissss/rhythmback.git](https://github.com/pudissss/rhythmback.git)

The workflow automatically clones these repos during CI/CD.

### 2. Configure GitHub Variables

In your GitHub repository settings, add these variables:

- `BACKEND_URL`: The public URL of your backend (e.g., `https://api.rhythm.com`)

### 3. Deploy

The workflow will:
1. Build Docker images for both frontend and backend
2. Push images to GitHub Container Registry (GHCR)
3. Create deployment artifacts
4. Optionally deploy to your server

## Local Development

```bash
# Start both services
docker-compose up --build

# Access the application
# Frontend: http://localhost:80
# Backend: http://localhost:8080
```

## Environment Variables

### Frontend Build
- `VITE_BASE_API_URL`: Backend API URL (default: `http://localhost:8080`)

### Backend Runtime
- `SPRING_DATASOURCE_URL`: Database connection string
- `SPRING_DATASOURCE_USERNAME`: Database username
- `SPRING_DATASOURCE_PASSWORD`: Database password

## Deployment

### Manual Deployment
1. Push to main branch
2. Workflow automatically builds and pushes images
3. Download deployment artifacts
4. Run `docker-compose up -d` on your server

### Automated Deployment
Uncomment and configure the deployment step in `.github/workflows/deploy.yml`:

```yaml
- name: Deploy to server
  run: |
    ssh user@server "cd /path/to/app && docker-compose pull && docker-compose up -d"
```

## Image Tags

Images are tagged with:
- `latest`: Latest main branch build
- `main-<sha>`: Specific commit builds
- `pr-<number>`: Pull request builds

## Monitoring

Check the Actions tab in GitHub to monitor builds and deployments.
