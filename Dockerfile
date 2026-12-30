# syntax=docker/dockerfile:1

FROM public.ecr.aws/debian/debian:trixie-slim AS runtime
RUN apt-get update -y && \
    apt-get upgrade -y && \
    apt-get install -y --no-install-recommends ca-certificates chromium && \
    update-ca-certificates && \
    rm -rf /var/lib/apt/lists/*
# Nothing here needs setuid/setgid; without them, bugs like CVE-2026-136270 cannot give root.
RUN find / -xdev -type f -perm /6000 -exec chmod a-s {} +
COPY ./bin/report-generator /
RUN ["/report-generator", "init-dir", "-p", "/data/"]
CMD ["/report-generator"]
