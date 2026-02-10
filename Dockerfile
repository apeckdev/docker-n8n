FROM n8nio/n8n:latest

USER root

# Install Docker CLI by downloading the static binary directly.
# This avoids dependency on package managers which might be stripped in the base image.
# We confirmed 'wget' exists in the base image.

# Download specific version of Docker client
# Using a newer version (27.3.1) to match potential host daemon version
ARG DOCKER_VERSION=27.3.1
RUN wget -qO- https://download.docker.com/linux/static/stable/x86_64/docker-${DOCKER_VERSION}.tgz | tar xvz -C /tmp/ && \
    mv /tmp/docker/docker /usr/local/bin/docker && \
    chmod +x /usr/local/bin/docker && \
    rm -rf /tmp/docker

# Copy custom entrypoint script
COPY docker-entrypoint-init.sh /docker-entrypoint-init.sh
RUN chmod +x /docker-entrypoint-init.sh

# Create directory for workflows
RUN mkdir -p /data/workflows && chown -R node:node /data/workflows

# Set the entrypoint to our custom script
ENTRYPOINT ["/docker-entrypoint-init.sh"]

# Verify installation
RUN docker --version
