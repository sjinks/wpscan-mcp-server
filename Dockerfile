FROM dhi.io/bun:1-alpine3.23-dev@sha256:47fd5a903b788532571ee806eef3135fb857d7fa3fa2c21264114d0f49b8ab61 AS build

WORKDIR /app
COPY package.json bun.lock ./
RUN ["bun", "install", "--frozen-lockfile"]

COPY . .
RUN ["bun", "run", "compile"]
RUN ["apk", "add", "--no-cache", "libstdc++"]

FROM dhi.io/alpine-base:3.24@sha256:065d040c7e258bb07ff24e40925d484c96f4aa22893ff47594831a870eda50fb
COPY --from=build /app/wpscan-mcp /usr/local/bin/wpscan-mcp
COPY --from=build /usr/lib/libgcc_s.* /usr/lib/libstdc++.* /usr/lib/
ENTRYPOINT [ "/usr/local/bin/wpscan-mcp" ]
