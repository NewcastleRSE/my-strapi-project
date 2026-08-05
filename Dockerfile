FROM node:24-alpine

RUN apk add --no-cache \
  build-base \
  gcc \
  autoconf \
  automake \
  zlib-dev \
  libpng-dev \
  nasm \
  bash \
  vips-dev \
  git

WORKDIR /opt/app
RUN chown -R node:node /opt/app
RUN mkdir -p /opt/app/node_modules/.strapi && chown -R node:node /opt/app/node_modules/.strapi

COPY package.json package-lock.json ./

RUN npm install -g node-gyp
RUN npm install

COPY --chown=node:node . .

ENV HOME=/home/node
ENV PATH=/opt/app/node_modules/.bin:$PATH

USER node

RUN npm run build

EXPOSE 1337

CMD ["npm", "run", "start"]
