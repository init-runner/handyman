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
    sudo \
    bats

# Set default build args
ARG USER=handyman
ARG HOME=/home/handyman
ARG SSH_DIR=/home/handyman/.ssh
ARG PUBLIC_KEY

ENV USER=${USER}
ENV HOME=${HOME}
ENV SSH_DIR=${SSH_DIR}
ENV PUBLIC_KEY=${PUBLIC_KEY}

RUN mkdir -p /run/sshd && chmod 755 /run/sshd

RUN mkdir -p ${SSH_DIR} && \
    echo "$PUBLIC_KEY" >> "$SSH_DIR/authorized_keys" && \
    chown -R "$USER:$USER" "$SSH_DIR"

RUN useradd "$USER"

RUN usermod -aG sudo "$USER"

WORKDIR $HOME
USER $USER

EXPOSE 22

CMD sudo service ssh restart && sleep infinity &

