FROM node:20-slim
WORKDIR /workspace

# Install Java for Allure
RUN apt-get update && apt-get install -y openjdk-17-jre-headless && rm -rf /var/lib/apt/lists/*

# Install dependencies
COPY package.json package-lock.json* ./
RUN npm ci --no-audit --no-fund || npm install

# Install Playwright browsers
RUN npx playwright install --with-deps

# Copy project
COPY . .

# Run tests and generate Allure report
RUN npm run test && npx allure generate allure-results -o allure-report --clean

CMD ["bash"]
