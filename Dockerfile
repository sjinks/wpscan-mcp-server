FROM dhi.io/bun:1-alpine3.23-dev@sha256:47fd5a903b788532571ee806eef3135fb857d7fa3fa2c21264114d0f49b8ab61 AS build

WORKDIR /app
COPY package.json bun.lock ./
RUN ["bun", "install", "--frozen-lockfile"]

COPY . .
RUN ["bun", "run", "compile"]
RUN ["apk", "add", "--no-cache", "libstdc++"]

FROM dhi.io/alpine-base:3.25@sha256:7088ae76cf22eed5f755fb88d42630d50cb13f2f4c8ff2fe68a74ec7d5152f67
COPY --from=build /app/wpscan-mcp /usr/local/bin/wpscan-mcp
COPY --from=build /usr/lib/libgcc_s.* /usr/lib/libstdc++.* /usr/lib/
ENTRYPOINT [ "/usr/local/bin/wpscan-mcp" ]
