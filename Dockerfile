FROM node:22-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm install -g npm@10.9.4 && npm ci
COPY . .
RUN npm run build

FROM node:22-alpine
WORKDIR /app
ENV NODE_ENV=production
ENV NITRO_HOST=0.0.0.0
COPY --chown=node:node --from=build /app/.output ./.output
EXPOSE 3002
USER node
CMD ["node", ".output/server/index.mjs"]
