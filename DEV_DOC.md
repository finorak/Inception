# DEV Documentation

<!--toc:start-->
- [DEV Documentation](#dev-documentation)
  - [How services are set-up](#how-services-are-set-up)
    - [Mariadb](#mariadb)
    - [Wordpress](#wordpress)
    - [Nginx](#nginx)
    - [Adminer](#adminer)
    - [Ftp](#ftp)
    - [Backup](#backup)
    - [Redis](#redis)
  - [Setting environment from scratch](#setting-environment-from-scratch)
  - [Building and launching](#building-and-launching)
  - [Manage docker cnotainer and volumes](#manage-docker-cnotainer-and-volumes)
    - [Volume has the set of command bellow (docker volume)](#volume-has-the-set-of-command-bellow-docker-volume)
    - [Container has the set of command bellow (docker container)](#container-has-the-set-of-command-bellow-docker-container)
  - [Project persistence](#project-persistence)
<!--toc:end-->

## How services are set-up

All services placement are structured so that once we look at it, we know what is that service.
And all services are placed inside the `srcs/requirements` directory.

### Mariadb

For data persistence so that when we relanch (`make up`) the services the next time all state
is preserved.

### Wordpress

This is the engine used to run the php code using `php-fpm`

To enter it, go to the following url: `finorako.42.fr` or you can also go to `finorako.42.fr/wp-admin` and it will redirect you to
the admin panel of Wordpress.

### Nginx

The server and proxy to decrypt data sent by navigator.

### Adminer

Used so that you can view the database from navigator. To enter, enter `finorako.42.fr/adminer.php` the default.
You can also customize it but you have to look at [DEV_DOC](./DEV_DOC.md) to look for more information.

### Ftp

You can also view the files inside the Wordpress by using any type of ftp client. For this example we are using the `ftp client`

> [!TIP]
> You have to install ftp first: `sudo apt install ftp`

Once that is done you can run: `ftp -p finorako.42.fr 2211` from your terminal and enter the
credential prompted by it and you can now view files used by wordpress.
You can upload and download from it for example and [more](https://linux.die.net/man/1/ftp)

### Backup

This is a custom, image I made (every image is custom made but this one is the simplest among them all).

As it's name suggest, thie service is used to backup mariadb data using crontab.
And backup are stored inside `~/data/backup` every hour.

### Redis

Many people can acess our project, so that's why I used REDIS, with redis, we can cache
things that are visted often to reduce lag on server.

## Setting environment from scratch

You need the following packages installed in your machine first:

- openssl
- curl
- wget
- docker
- docker compose

Rename the folder secrets.example into secrets and follow the instruction inside [README](./README.md) and you'll be able to set up the secrets and environment needed to run the project.

You can also change the dns to your liking by adding `127.0.0.1	<custom_dns>` inside `/etc/hosts`

## Building and launching

At the root of this project there is the file `Makefile` you have the following command:

- `make build`: To build the project.
- `make up`: launch the project.
- `make down`: stop the project.

You can also use docker compose:

- `docker compose -f srcs/docker-compose.yaml up -d`: launch the project in detach mode
- `docker compose -f srcs/docker-compose.yaml build`: build the project
- `docker compose -f srcs/docker-compose.yaml down -v`: stop the project

## Manage docker cnotainer and volumes

You have the following commands to manage docker container and volumes

### Volume has the set of command bellow (docker volume)

- `create`: creating a new volume
- `ls`: list all volumes
- `rm`: delete the volume if no conatiner is using it.
- `inspect`: inspect the volume

### Container has the set of command bellow (docker container)

- `logs`: view logs from the running container
- `exec`: run a command inside a running container.
- `inspect`: inspect the running container.
- `ls`: list all containers.

## Project persistence

Inside `Makefile` there is a create-dir reciepe, this create the directory where we want to
store our project's data and sites.

You can view them being created when running the project and see all the data created inside them.
