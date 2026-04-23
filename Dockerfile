# 使用符合 Astro 要求的 Node 版本
FROM node:22.12-alpine

# 啟用 corepack（使用 pnpm）
RUN corepack enable

# 設定工作目錄
WORKDIR /app

# 先複製 package 檔（利用 cache）
COPY package.json pnpm-lock.yaml ./

# 安裝依賴
RUN pnpm install

# 複製所有檔案
COPY . .

# 開發模式預設 port
EXPOSE 4321

# 預設啟動 dev（可被覆蓋）
CMD ["pnpm", "dev", "--host"]