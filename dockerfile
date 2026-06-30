# ---- Stage 1: Build the Vite frontend ----
FROM node:18-alpine AS build
WORKDIR /app
COPY package.json .
RUN npm install
COPY . .
RUN npm run build

# ---- Stage 2: Lean production image ----
FROM node:18-alpine
WORKDIR /app
COPY package.json .
RUN npm install --omit=dev
COPY index.js .
COPY --from=build /app/dist ./public

EXPOSE 5000
CMD ["npm", "start"]