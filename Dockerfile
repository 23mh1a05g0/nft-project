# Use Node.js 18 on Alpine Linux for a small footprint
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Copy package definition first to leverage Docker cache
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the source code
COPY . .

# Compile the contracts to ensure everything is valid before testing
RUN npx hardhat compile

# Default command: Run the test suite
CMD ["npx", "hardhat", "test"]