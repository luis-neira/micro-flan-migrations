FROM node:20-alpine

RUN apk add --no-cache bash postgresql15-client

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

# CMD ["graphile-migrate", "watch"]
CMD ["npm", "run", "init"]
