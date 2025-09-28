#! /bin/bash

# Clean up any existing container
podman rm -f handyman || true

PUBLIC_KEY_PATH="${HOME}/.ssh/id_ed25519.pub"

podman build . --tag handyman:latest  \
  --build-arg USER="${USER}" \
  --build-arg HOME="/home/${USER}" \
  --build-arg SSH_DIR="/home/${USER}/.ssh" \
  --build-arg PUBLIC_KEY="$(cat ${PUBLIC_KEY_PATH})"

podman run --rm -d -it \
    -p 9022:22 \
  --name handyman \
  handyman:latest

podman ps

echo "To connect to the container via SSH, use the following command:"
echo "ssh ${USER}@$(podman inspect handyman | jq -r '.[0].NetworkSettings.IPAddress') -p 9022"
