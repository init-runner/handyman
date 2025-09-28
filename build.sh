#! /bin/bash

PUBLIC_KEY_PATH="${HOME}/.ssh/id_ed25519.pub"

podman build . --tag handyman:latest  \
  --build-arg USER="${USER}" \
  --build-arg HOME="/home/${USER}" \
  --build-arg SSH_DIR="/home/${USER}/.ssh" \
  --build-arg PUBLIC_KEY="$(cat ${PUBLIC_KEY_PATH})"

podman rm -f handyman || true

podman run --rm -d \
    -p 2222:22 \
  --name handyman \
  handyman:latest


# display the ssh command to connect to the container ip
echo "ssh -o StrictHostKeyChecking=no ${USER}@$(podman inspect handyman | jq -r '.[0].NetworkSettings.IPAddress') -p 2222"


