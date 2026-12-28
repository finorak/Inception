# Base image to pull/use
FROM alpine:3.24

# Where do we want to work

# Installing dependencies
RUN apk add --no-cache \
    openssl curl ca-certificates \
    nginx


# ==== COPY CONFIGURATION START ====
RUN mkdir -p /etc/nginx/
COPY ./conf/nginx.conf /etc/nginx/
# ==== COPY CONFIGURATION END ====

# TODO: only allow 443 in the future, but since it works for now
# we'll use it till we rich changing the conf.
EXPOSE 443
# THIS IS FOR TES
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
