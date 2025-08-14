FROM debian:bookworm-slim AS banking-built

# --platform linux/arm/v8 => TARGETOS=linux, TARGETARCH=arm, TARGETVARIANT=v8, LIB=lib
# --platform linux/amd64  => TARGETOS=linux, TARGETARCH=amd64, TARGETVARIANT=, LIB=lib64
ARG TARGETOS TARGETARCH TARGETVARIANT
ENV TARGETOS=${TARGETOS} TARGETARCH=${TARGETARCH} TARGETVARIANT=${TARGETVARIANT}
ENV LIB=${TARGETARCH#amd}
ENV LIB=lib${LIB#arm}
ENV IMAGE=bookworm

RUN apt update
 
RUN apt install --yes \
    vim \
    git \
    alien fakeroot build-essential autoconf automake libtool pkg-config
#     sudo vim git gcc curl make pkg-config patchelf autoconf automake libtool
# 
# RUN apt install --yes \
#     perf-tools-unstable systemtap-sdt-dev \
#     libreadline-dev libncurses-dev libbz2-dev liblzma-dev zlib1g-dev \
#     libsqlite3-dev libgdbm-dev uuid-dev libffi-dev \
#     libssl-dev libexpat-dev
# 
# RUN mkdir -p /usr/share/libpostal
# RUN chmod a+rw /usr/share/libpostal

RUN mkdir -p /usr/share/libpostal
RUN chmod a+rw /usr/share/libpostal

RUN echo "PS1=\"🆘 root@docker:\\w # \"" >> /root/.bashrc
RUN echo "PS1=\"✅ localuser@docker:\\w \$ \"" >> /etc/bash.bashrc
