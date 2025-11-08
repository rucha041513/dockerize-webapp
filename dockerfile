# 1️⃣ Base image
FROM node:18-alpine

# 2️⃣ Working directory inside container
WORKDIR /app

# 3️⃣ Copy package files and install dependencies
COPY package*.json ./
RUN npm install

# 4️⃣ Copy rest of app files
COPY . .

# 5️⃣ Expose app port
EXPOSE 8080

# 6️⃣ Run the app
CMD ["npm", "start"]
