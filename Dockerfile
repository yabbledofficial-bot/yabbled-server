FROM node:22-slim
WORKDIR /app
COPY package.json ./
RUN npm install --omit=dev
COPY . .
ENV DB_PATH=/data/yabbled.db PORT=8080
VOLUME /data
EXPOSE 8080
CMD ["node","server.js"]
