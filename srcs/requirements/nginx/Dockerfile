# Base image to pull/use
FROM alpine:3.24

# Where do we want to work

# Running command at buildtime so that
# it is stored accros image
# TODO: installing nginx in the image
# RUN 

COPY ./tools/nginx.conf /etc/nginx/nginx.conf

EXPOSE 8000


# Command to lanch on container startup, might be this or not.
# CMD ["nginx", "-g", "daemon off;"]
