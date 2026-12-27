FROM node:24-alpine

WORKDIR /usr/src/app

RUN corepack enable

ARG DATABASE_URL

ENV DATABASE_URL=${DATABASE_URL}}

COPY . .

RUN pnpm install --frozen-lockfile

RUN pnpm --filter @repo/database run db:generate

RUN pnpm --filter @repo/web run build

EXPOSE 3000

CMD ["pnpm", "--filter", "@repo/web", "run", "start"]


