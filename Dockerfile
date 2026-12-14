FROM node:16-alpine AS build

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .
RUN npm run build

FROM nginx:stable-alpine

COPY nginx-main.conf /etc/nginx/nginx.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY docker/entrypoint.sh /usr/local/bin/bhhb-entrypoint.sh
COPY --from=build /app/dist/burp-http-history-browser /usr/share/nginx/html

RUN chmod +x /usr/local/bin/bhhb-entrypoint.sh

EXPOSE 80

ENTRYPOINT ["/usr/local/bin/bhhb-entrypoint.sh"]
CMD ["nginx", "-g", "daemon off;"]
