# You need to build [ghidra](https://github.com/NationalSecurityAgency/ghidra/)
FROM ghidra/ghidra:12.0.4_PUBLIC AS ghidra

FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    xvfb x11vnc openbox novnc websockify \
    openjdk-21-jdk fonts-dejavu-core \
    && rm -rf /var/lib/apt/lists/*

COPY --from=ghidra /ghidra /ghidra

# Ensure home dir exists with correct ownership
RUN mkdir -p /home/ghidra/.ghidra

EXPOSE 6080
CMD ["tail" ,"-f", "/dev/null"]