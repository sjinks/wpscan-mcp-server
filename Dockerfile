FROM dhi.io/bun:1-alpine3.23-dev@sha256:6ef3f818c7c7daca3ceda662417afbb26de861258876e1b11eda0a65bc8edb21 AS build

WORKDIR /app
COPY package.json bun.lock ./
RUN ["bun", "install", "--frozen-lockfile"]

COPY . .
RUN ["bun", "run", "compile"]
RUN ["apk", "add", "--no-cache", "libstdc++"]

FROM dhi.io/alpine-base:3.24@sha256:95a344d9d04d2654776d81c5c0f42f791df47428eb26d90d56b5249749f56478
COPY --from=build /app/wpscan-mcp /usr/local/bin/wpscan-mcp
COPY --from=build /usr/lib/libgcc_s.* /usr/lib/libstdc++.* /usr/lib/
ENTRYPOINT [ "/usr/local/bin/wpscan-mcp" ]
