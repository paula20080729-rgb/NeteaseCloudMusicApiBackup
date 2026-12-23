FROM node:lts-alpine

RUN apk add --no-cache tini && npm install -g yarn@1.22.22

ENV NODE_ENV production
USER node

WORKDIR /app

COPY --chown=node:node . ./

RUN yarn --network-timeout=100000

EXPOSE 3000

CMD [ "/sbin/tini", "--", "node", "app.js" ]
