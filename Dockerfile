FROM node:22-slim
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY . .
ENV NODE_ENV=production
RUN mkdir -p data && chown node:node data
USER node
VOLUME /app/data
EXPOSE 3000
CMD ["node", "server/index.js"]
