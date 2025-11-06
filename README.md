React App with Multi-Stage Dockerfile
====================================

This sample project demonstrates a production-ready multi-stage Docker build for a React app created with Vite.

Contents:
- frontend/: Vite + React application
- Dockerfile: multi-stage build (node build stage -> nginx runtime)
- .dockerignore
- nginx.conf: minimal nginx config to serve static files

Build and run locally (from project root):
1. Build the docker image:
   docker build -t react-multistage:latest .

2. Run container:
   docker run --rm -p 80:80 react-multistage:latest

3. Open http://localhost in your browser.

Notes:
- The Dockerfile uses a node build stage to install dependencies and build the app,
  then copies only the ./dist output into a slim nginx image.
- This keeps the final image small and omits dev dependencies.
