# ---------- Stage 1: Build Frontend ----------
FROM node:18 AS frontend-build

WORKDIR /app/frontend
COPY frontend/package*.json ./
RUN npm install
COPY frontend/ .
RUN npm run build

# ---------- Stage 2: Backend ----------
FROM node:18

WORKDIR /app

# Copy backend files
COPY backend/package*.json ./backend/
RUN cd backend && npm install

COPY backend ./backend

# Copy frontend build to backend public folder
COPY --from=frontend-build /app/frontend/build ./backend/public

WORKDIR /app/backend

EXPOSE 5000

CMD ["npm", "start"]
