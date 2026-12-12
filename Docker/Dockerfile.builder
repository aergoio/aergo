FROM golang:1.25.11-alpine3.24 AS builder
ARG GIT_TAG=master
ENV CGO_CFLAGS="-D_LARGEFILE64_SOURCE"
# gmp 6.3.0 configure uses pre-C23 (K&R style) test programs, which fail with GCC 15+ (default -std=gnu23)
ENV CFLAGS="-std=gnu17"
RUN apk update && apk add git cmake build-base m4 g++
RUN git clone --branch ${GIT_TAG} --recursive https://github.com/aergoio/aergo.git \
    && cd aergo \
    && make aergosvr polaris colaris aergocli aergoluac brick
