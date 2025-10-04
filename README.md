# IT Tools Docker Setup Guide

This repository provides multiple ways to run the [IT Tools](https://github.com/CorentinTh/it-tools) project using Docker. IT Tools is a collection of handy online tools for developers with great UX.

## 🚀 Quick Start (Recommended)

### Option 1: Using Pre-built Images

The easiest way to run IT Tools is using the official pre-built Docker images:

#### From Docker Hub:
```bash
docker run -d --name it-tools --restart unless-stopped -p 8080:80 corentinth/it-tools:latest
```

#### From GitHub Container Registry:
```bash
docker run -d --name it-tools --restart unless-stopped -p 8080:80 ghcr.io/corentinth/it-tools:latest
```

After running the command, access the application at: http://localhost:8080

### Option 2: Using Docker Compose (Pre-built)

1. Edit the `docker-compose.yml` file and uncomment the image line:
```yaml
# Option 1: Use pre-built image (recommended for most users)
image: corentinth/it-tools:latest

# Option 2: Build from source using custom Dockerfile
# build: .
```

2. Run with Docker Compose:
```bash
docker-compose up -d
```

## 🛠️ Building from Source

If you want to build the application from source or customize it:

### Option 3: Build Custom Docker Image

```bash
# Build the image
docker build -t it-tools-custom .

# Run the container
docker run -d --name it-tools --restart unless-stopped -p 8080:80 it-tools-custom
```

### Option 4: Docker Compose (Build from Source)

1. Edit the `docker-compose.yml` file and comment out the image line:
```yaml
# Option 1: Use pre-built image (recommended for most users)
# image: corentinth/it-tools:latest

# Option 2: Build from source using custom Dockerfile
build: .
```

2. Build and run:
```bash
docker-compose up -d --build
```

## 📁 Project Structure

The setup includes:
- `Dockerfile` - Multi-stage build that clones, builds, and serves the application
- `docker-compose.yml` - Container orchestration with health checks and resource limits
- `nginx.conf` - Web server configuration for SPA routing
- `README.md` - This documentation

## ⚙️ Configuration

### Port Configuration
- Default port mapping: `8080:80` (host:container)
- Change the host port by modifying the docker run command or docker-compose.yml:
```bash
docker run -d --name it-tools --restart unless-stopped -p 3000:80 corentinth/it-tools:latest
```

### Resource Limits
The docker-compose.yml includes optional resource limits:
- Memory limit: 256MB
- Memory reservation: 128MB

### Health Checks
Health checks are configured to ensure the container is running properly:
- Check interval: 30 seconds
- Timeout: 3 seconds
- Retries: 3
- Start period: 10 seconds

## 🔧 Customization

### Environment Variables
The application supports various environment variables for customization. Refer to the [original repository](https://github.com/CorentinTh/it-tools) for details.

### Nginx Configuration
The `nginx.conf` file is optimized for single-page applications with proper routing fallback to `index.html`.

## 🚀 Alternative Deployment Options

The original project also supports:
- [Cloudron](https://www.cloudron.io/store/tech.ittools.cloudron.html)
- [Tipi](https://www.runtipi.io/docs/apps-available)
- [Unraid](https://unraid.net/community/apps?q=it-tools)

## 📝 Commands Reference

### Docker Commands
```bash
# Pull latest image
docker pull corentinth/it-tools:latest

# Run container
docker run -d --name it-tools --restart unless-stopped -p 8080:80 corentinth/it-tools:latest

# Stop container
docker stop it-tools

# Remove container
docker rm it-tools

# View logs
docker logs it-tools

# View running containers
docker ps
```

### Docker Compose Commands
```bash
# Start services
docker-compose up -d

# Stop services
docker-compose down

# Rebuild and start
docker-compose up -d --build

# View logs
docker-compose logs

# View status
docker-compose ps
```

## 🔗 Links

- **Live Demo**: [https://it-tools.tech/](https://it-tools.tech/)
- **Source Code**: [https://github.com/CorentinTh/it-tools](https://github.com/CorentinTh/it-tools)
- **Docker Hub**: [https://hub.docker.com/r/corentinth/it-tools](https://hub.docker.com/r/corentinth/it-tools)
- **GitHub Packages**: [https://github.com/CorentinTh/it-tools/pkgs/container/it-tools](https://github.com/CorentinTh/it-tools/pkgs/container/it-tools)

## 📄 License

This project is under the GNU GPLv3 license. See the [original repository](https://github.com/CorentinTh/it-tools/blob/main/LICENSE) for more details.