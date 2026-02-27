FROM mcr.microsoft.com/playwright:v1.58.2-jammy

WORKDIR /app

COPY package*.json ./
RUN npm install

# ADD THIS LINE to install the branded browsers:
RUN npx playwright install chrome

COPY . .

CMD ["npx", "playwright", "test"]