FROM ubuntu:24.04

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    dnsutils \
    netcat-traditional \
    nmap \
    iputils-ping \
    curl \
    net-tools \
    iproute2 \
    traceroute \
    tcpdump \
    mtr \
    vim \
    jq \
    git \
    rsync \
    unzip \
    tar \
    openssh-server \
    busybox \
    sudo

# Set default build args
ARG USER=handyman
ARG HOME=/home/handyman
ARG SSH_DIR=/home/handyman/.ssh
ARG PUBLIC_KEY

ENV USER=${USER}
ENV HOME=${HOME}
ENV SSH_DIR=${SSH_DIR}
ENV PUBLIC_KEY=${PUBLIC_KEY}

RUN useradd -m -s /bin/bash -d "$HOME" "$USER" && \
    mkdir -p "$SSH_DIR" && \
    chown -R "$USER:$USER" "$SSH_DIR" && \
    chmod 700 "$SSH_DIR"

RUN echo "$USER ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers
# RUN echo "Host remotehost\n\tStrictHostKeyChecking no\n" >> "$SSH_DIR/config"

RUN mkdir -p /run/sshd && chmod 755 /run/sshd

EXPOSE 22


RUN echo "$PUBLIC_KEY" >> "$SSH_DIR/authorized_keys" && \
    chown "$USER:$USER" "$SSH_DIR/authorized_keys" && \
    chmod 600 "$SSH_DIR/authorized_keys"

ENTRYPOINT sudo service ssh start && sleep infinity

WORKDIR $HOME
USER $USER
