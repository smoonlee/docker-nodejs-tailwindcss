# syntax=docker/dockerfile:1

FROM node:25.2.1-alpine AS base

# Ensure the OS packages in the image are updated/patched.
RUN apk update \
	&& apk upgrade --no-cache

# Some scanners flag CVEs in npm's bundled dependencies (e.g., glob/tar). Keep npm patched.
ARG NPM_VERSION=11.7.0
RUN npm i -g "npm@${NPM_VERSION}" --silent \
	&& npm --version

FROM base AS deps
WORKDIR /app
COPY package.json package-lock.json* ./
RUN npm ci

FROM deps AS build
COPY . .
RUN npm run build

FROM base AS prod-deps
WORKDIR /app
COPY package.json package-lock.json* ./
RUN npm ci --omit=dev

FROM base AS runtime
ENV NODE_ENV=production
WORKDIR /app

COPY --from=prod-deps /app/node_modules ./node_modules
COPY --from=build /app/public ./public
COPY --from=build /app/src ./src

EXPOSE 3000
CMD ["node", "src/server.js"]
