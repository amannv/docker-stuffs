FROM node:24-alpine

WORKDIR /usr/src/app

RUN corepack enable

COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./

RUN pnpm install --frozen-lockfile

COPY . .

RUN pnpm --filter @repo/database run db:generate

RUN pnpm --filter @repo/http-backend run build

EXPOSE 3001

CMD ["pnpm", "--filter", "@repo/http-backend", "run", "start"]


