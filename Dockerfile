FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y curl vim mysql-client && \
    apt-get clean

# usuário não-root (IMPORTANTE no OpenShift)
RUN useradd -u 1001 appuser

USER 1001

CMD ["sleep", "infinity"]
