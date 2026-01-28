FROM node:20-alpine

# Set working directory
WORKDIR /usr/src/app

# Install pnpm
RUN npm install -g pnpm

# Copy package files
COPY package.json pnpm-lock.yaml* ./

# Install dependencies
RUN pnpm install

# Copy app source code
COPY . .

# Expose the application port
EXPOSE 3000

# Set default command
CMD ["pnpm", "run", "dev"]