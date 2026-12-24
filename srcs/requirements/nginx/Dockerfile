# Base image to pull/use
FROM nginx:1.31.10-alpine

# Where do we want to work

COPY ./tools/nginx.conf /etc/nginx/nginx.conf

EXPOSE 8000

# Running command at buildtime so that
# it is stored accros image
# RUN apk update

# Command to lanch on container startup.
CMD ["nginx", "-g", "daemon off"]
