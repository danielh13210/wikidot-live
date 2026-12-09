FROM debian:trixie-slim AS codebase-prep
RUN mkdir /app
WORKDIR /app
COPY . .
RUN rm Dockerfile

FROM python:3.13-slim-trixie AS runner
RUN mkdir /app
WORKDIR /app
RUN apt-get update \
    && apt-get install -y --no-install-recommends libatomic1 xvfb xauth \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*
COPY --from=codebase-prep /app .
RUN pip3 install -r requirements.txt
RUN playwright install --with-deps chromium
