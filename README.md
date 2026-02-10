# Dockerized n8n with Auto-Import

This repository provides a Docker-based setup for [n8n](https://n8n.io/) with automated workflow importing capabilities. It simplifies deployment by allowing you to define workflows as JSON files in a local directory, which are automatically imported into n8n upon container startup.

## Features

-   **Automated Workflow Import**: Place your exported n8n workflow JSON files in the `workflows/` directory, and they will be imported automatically when the container starts.
-   **Docker Compose Setup**: Easy orchestration with `docker-compose`.
-   **Custom Entrypoint**: A shell script handles the import logic before launching n8n.
-   **Docker-in-Docker Support**: Configured to allow n8n to manage Docker containers on the host system (e.g., for "Execute Command" nodes running `docker run`).

## Prerequisites

-   [Docker](https://docs.docker.com/get-docker/) installed.
-   [Docker Compose](https://docs.docker.com/compose/install/) installed.

## Getting Started

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/YOUR_USERNAME/docker-n8n.git
    cd docker-n8n
    ```

2.  **Add your workflows:**
    Export your n8n workflows as JSON files and place them in the `workflows/` directory.
    Example: `workflows/my-awesome-workflow.json`

3.  **Start the container:**
    ```bash
    docker-compose up -d --build
    ```

4.  **Access n8n:**
    Open your browser to [http://localhost:5678](http://localhost:5678).

## Workflow Auto-Import Mechanism

The `docker-entrypoint-init.sh` script runs at container startup. It scans the `/data/workflows` directory (mounted from your local `workflows/` folder) and executes `n8n import:workflow` for each JSON file found.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
