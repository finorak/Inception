# Base image to pull/use
FROM alpine:3.24

# Where do we want to work

# Running command at buildtime so that
# it is stored accros image
RUN apk update && apk upgrade -y # \
# TODO: installing nginx in the image

COPY ./tools/nginx.conf /etc/nginx/nginx.conf

EXPOSE 8000


# Command to lanch on container startup.
# CMD ["nginx", "-g", "daemon off;"]
