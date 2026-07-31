FROM node:lts-alpine AS build

WORKDIR /build

RUN corepack enable

COPY package.json yarn.lock .yarnrc.yml ./
COPY .yarn/plugins/ .yarn/plugins/
COPY .yarn/releases/ .yarn/releases/
COPY .swcrc webpack.config.js ./
COPY src/ src/

RUN yarn install --immutable && yarn build

FROM node:lts-alpine

RUN set -ex && mkdir /app
RUN apk add --no-cache bash openssl python3 youtube-dl \
    && wget https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -O /usr/local/bin/yt-dlp \
    && chmod a+rx /usr/local/bin/yt-dlp \
    && printf '--cache-dir /var/cache/yt-dlp\n--js-runtimes node:/usr/local/bin/node\n' | tee /etc/yt-dlp.conf

COPY --from=build /build/precompiled/* /app/
COPY generate-cert.sh /app/

WORKDIR /app

RUN bash ./generate-cert.sh \
    && rm -f ca.key ca.srl server.csr

ENV SIGN_CERT /app/server.crt
ENV SIGN_KEY /app/server.key
ENV NODE_ENV production

EXPOSE 8080 8081

ENTRYPOINT ["node", "app.js"]
