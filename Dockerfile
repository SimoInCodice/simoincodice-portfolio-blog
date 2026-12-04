FROM klakegg/hugo:ext-alpine AS builder

WORKDIR /src
COPY . .

RUN if [ -f .gitmodules ]; then git submodule update --init --recursive; fi

RUN hugo --minify

FROM nginx:alpine AS runtime

COPY --from=builder /src/public /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]