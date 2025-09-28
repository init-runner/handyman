#! /bin/bash

CONTAINER_NAME="handyman"
PUBLIC_KEY_PATH="${HOME}/.ssh/id_ed25519.pub"

# Clean up any existing container
podman rm -f ${CONTAINER_NAME} || true

# Build container image
podman build . --tag ${CONTAINER_NAME}:latest  \
  --build-arg USER="${USER}" \
  --build-arg HOME="/home/${USER}" \
  --build-arg SSH_DIR="/home/${USER}/.ssh" \
  --build-arg PUBLIC_KEY="$(cat ${PUBLIC_KEY_PATH})"

# Run the container
podman run --rm -d -it \
  --publish 9022:22 \
  --volume ${PWD}:"/home/${USER}/workspace" \
  --name ${CONTAINER_NAME} \
  ${CONTAINER_NAME}:latest

# List running containers
podman ps

# Display connection info
echo "To connect to the container via SSH, use the following command:"
echo "ssh ${USER}@$(podman inspect ${CONTAINER_NAME} | jq -r '.[0].NetworkSettings.IPAddress') -p 9022"
