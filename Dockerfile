FROM ubuntu:22.04

RUN apt-get update && \
  apt-get install -y libguestfs-tools && \
  rm -rf /var/lib/apt/lists/*

ENV LIBGUESTFS_DEBUG=1
ENV LIBGUESTFS_TRACE=1

ENTRYPOINT ["virt-sparsify"]

