FROM node:20-alpine
WORKDIR /app

ENV NODE_ENV=production
ENV SESSION_SECRET=Bm4ZF358aZ5uzpKmnZMaGA4MTHdrfBNUANJEe81o35A=
ENV DATABASE_URL=mysql://degase:Degase@2026@db:3306/portal_db
ENV VITE_API_URL=http://10.3.138.19:3000
ENV OAUTH_SERVER_URL=http://10.3.138.19:3000

COPY package*.json ./
RUN npm install --legacy-peer-deps
COPY . .
RUN npm run build --if-present
EXPOSE 3000
CMD ["npm", "start"]
