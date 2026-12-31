_This project has been created as part of the 42 curriculum by finorako._

# Inception

<!--toc:start-->

- [Inception](#inception)
  - [Description](#description)
  - [Resources](#resources)
    - [AI usage](#ai-usage)
  - [Instructions](#instructions)
    - [Prerequise](#prerequise)
    - [Secrets folder](#secrets-folder)
    - [env](#env)
    - [Command instruction](#command-instruction)
  - [Project description](#project-description)
    - [Virtual Machines vs Docker](#virtual-machines-vs-docker)
    - [Secrets vs Environment Variables](#secrets-vs-environment-variables)
    - [Docker Network vs Host Netowrk](#docker-network-vs-host-netowrk)
    - [Docker Volumes vs Bind Mounts](#docker-volumes-vs-bind-mounts)

<!--toc:end-->

## Description

Inception is a system administration project focused on building a reproducible,
production-style WordPress stack without prebuilt application images. Each
service runs in its own minimal container—NGINX for HTTPS ingress,
WordPress + PHP-FPM for application serving, and MariaDB for
persistence—wired together via Docker Compose, environment secrets,
named volumes, and a dedicated bridge network.

## Resources

- [Docker engine Installation](https://docs.docker.com/engine/install/debian/)
- [Building best practice](https://docs.docker.com/build/building/best-practices/)
- [Write your first Dockerfile](https://docs.docker.com/learn/content/write-your-first-dockerfile/)
- [Dockerfile vs docker-compose.yaml](https://www.reddit.com/r/docker/comments/ujbspp/dockerfile_vs_dockercomposeyaml_im_having_a_hard/)
- [Dockerfile and docker compose](https://shivam1410.medium.com/dockerfile-and-docker-compose-d1bff2de4bf3)
- [Starting with docker](https://shivam1410.medium.com/starting-with-docker-cli-34c55ce18136)
- [How to set up nginx](https://nginx.org/en/docs/beginners_guide.html)
- [Docker sock permission](https://forums.docker.com/t/permission-for-v-var-run-docker-sock/132976)
- [Trying to understand the relationship between vulnerability, CVE and fix versions](https://www.reddit.com/r/cybersecurity/comments/1j4ziub/trying_to_understand_the_relations_between/)
- [Mariadb](https://mariadb.com/docs/server)
- [What is Secure File Transfer Protocol (SFTP)](https://www.thruinc.com/wp-content/uploads/2024-What-Is-SFTP-The-Complete-SFTP-Guide-V2_1.pdf)
- [SFTP tutorial examples](https://www.baeldung.com/linux/sftp-tutorial-examples)
- [Write a Dockerfile](https://www.stephane-robert.info/docs/conteneurs/images-conteneurs/ecrire-dockerfile/)
- [Mariadb rlease](https://mariadb.org/mariadb/all-releases/)
- [Nginx news](https://nginx.org/news.html)
- [Wordpress Release](https://wordpress.org/download/releases/)
- [Difference between Dockerfile Compose and Dockerfile](https://stackoverflow.com/questions/29480099/whats-the-difference-between-docker-compose-vs-dockerfile)
- [Dockerizing nginx](https://medium.com/@srikanthjosyula/dockerizing-nginx-a-step-by-step-guide-for-beginners-a9bdc1944a44)
- [Nginx Directory Structur](https://wiki.debian.org/Nginx/DirectoryStructure?pow_referer=)
- [Nginx configuration rules](https://docs.f5.com/app-delivery/platform/nginx-configuration/configuration-rules/)
- [Docker compose deplying nginx and a backend app](https://medium.com/@srikanthjosyula/docker-compose-deploying-nginx-and-a-backend-app-6183d4d33bfd)
- [Advanced configuration and use case in nginx](https://wisdom.gitbook.io/gyan/nginx/advanced-configuration-and-use-cases-in-nginx)
- [Reverse proxy](https://www.f5.com/glossary/reverse-proxy)
- [What is nginx](https://www.reddit.com/r/nginx/comments/mvatwk/what_is_nginx_explain_to_me_like_im_5_because_im/)
- [Proxy vs Reverse Proxy](https://www.youtube.com/watch?v=4NB0NDtOwIQ)
- [Nginx serving compressed multiple static files](https://dev.to/alxizr/nginx-serving-compressed-multiple-static-files-w-unique-paths-using-docker-for-improved-performance-501g)
- [Comprehensive guid to Nginx](https://medium.com/@sanathshetty444/comprehensive-guide-to-nginx-from-basic-setup-to-production-ready-load-balancing-a6209c604305)
- [Local Nginx to container](https://forums.docker.com/t/local-nginx-to-wordpress-php-fpm-container/124276)
- [Purpose of nginx daemon off](https://labex.io/questions/what-is-the-purpose-of-the-nginx-g-daemon-off-command-in--871954)
- [TLS](https://en.wikipedia.org/wiki/Transport_Layer_Security)
- [Difference between cmd, run, entrypoing](https://www.baeldung.com/ops/dockerfile-run-cmd-entrypoint)
- [Mariadb docker](https://www.ionos.fr/digitalguide/hebergement/aspects-techniques/mariadb-docker/)
- [Wordpress deployment with nginx, php-fpm and Mariadb](https://medium.com/swlh/wordpress-deployment-with-nginx-php-fpm-and-mariadb-using-docker-compose-55f59e5c1a)
- [Docker compose](https://docs.docker.com/reference/compose-file/build/#no_cache)
- [Docker compose man page](https://manpages.org/docker-compose)
- [Docker compose context guid](https://www.baeldung.com/ops/docker-compose-context-guide)
- [Custom name for docker with docker-compose.yml]
- [Beginer frindly on how to install Mariadb](https://medium.com/illumination/how-i-installed-mariadb-in-docker-a-beginner-friendly-guide-46f15c8ffc03)
- [Exposing multiple ports](https://forums.docker.com/t/how-to-use-multiple-containers-with-same-port-and-without-making-those-ports-available-to-the-host-machine/120969/11)
- [Dockerizing mariadb with alpine](https://community.hetzner.com/tutorials/dockerizing-mariadb-with-alpine-linux/)
- [Secrets vs .env](https://forums.docker.com/t/understanding-security-implications-of-secrets-vs-env-vars-in-docker-compose/145903)
- [Managing secrets without vault](https://wbarillon.medium.com/managing-secrets-without-vault-securing-production-secrets-with-docker-compose-d12c93ad3ae3)
- [Docker Container Initialization](https://www.baeldung.com/ops/docker-exec-process-replacement)
- [Managing secrts](https://docs.docker.com/compose/how-tos/use-secrets/)
- [Mariadb docs](https://mariadb.com/docs/server/clients-and-utilities/deployment-tools/mariadb-install-db)
- [Mariadb and alpine](https://wiki.alpinelinux.org/wiki/MariaDB?__goaway_challenge=cookie&__goaway_id=7bff75114724b8bf821fe09d785f82f3)
- [Hosting wordpress on alpine](https://wiki.alpinelinux.org/wiki/WordPress?__goaway_challenge=cookie&__goaway_id=53f54a42c19f1c956fa9d9c0d4e56aaf&__goaway_referer=https%3A%2F%2Fwww.google.com%2F)
- [wp-cli handbook](https://make.wordpress.org/cli/handbook/guides/installing/)
- [wordpress-mysql](https://github.com/docker/awesome-compose/blob/master/wordpress-mysql/compose.yaml)
- [Using openssl to generate certificate](https://www.ibm.com/docs/en/api-connect/software/10.0.x_cd?topic=profile-using-openssl-generate-format-certificates)
- [Why i love wp-cli](https://lumumbas-blog.co.ke/this-is-why-i-love-wp-cli/)
- [php-fpm](https://linux.die.net/man/8/php-fpm)
- [What is php-fpm](https://www.stackscale.com/blog/php-fpm-high-traffic-websites/)
- [mysql command](https://dev.mysql.com/doc/refman/9.7/en/mysql.html)
- [Unlocking nginx](https://www.youtube.com/watch?v=YsxYX30bkx4)
- [Understanding nginx.conf](https://medium.com/@joeducer.official/understanding-nginx-conf-the-file-that-controls-everything-your-server-does-05b824b867c0)
- [php-fpm listen directive](https://serversforhackers.com/c/php-fpm-configuration-the-listen-directive)
- [nginx.conf directive documentation](https://man.openbsd.org/OpenBSD-5.5/nginx.conf.5)
- [nginx location directive](https://www.keycdn.com/support/nginx-location-directive)
- [Docker compose healthcheck directive](https://cyberpanel.net/blog/docker-compose-healthcheck)
- [Local secure nginx with openssl](https://arie-m-prasetyo.medium.com/local-secure-web-server-with-nginx-and-ssl-125256e7a2f5)
- [Fool proof nginx](https://blog.nginx.org/blog/future-proof-your-tls-adopting-post-quantum-cryptography-today-with-nginx)
- [Configure an FTP server](https://www.ionos.fr/digitalguide/serveur/configuration/configurer-un-serveur-ftp/)
- [Vsftpd config](https://linux.die.net/man/5/vsftpd.conf)
- [ftp alternative](https://fromsmash.com/alternatives/ftp)
- [Uploading files with curl](https://medium.com/@petehouston/upload-files-with-curl-93064dcccc76)
- [alpine and grafna](https://kb.shells.com/tutorials/Alpine_Linux_Latest/Grafana/)
- [Install grafna](https://www.kimsufi.com/fr/blog/install-prometheus-grafana-dedicated-server/)
- [metrics collection with grafna](https://wiki.linux-server-admin.com/software/metrics-collection/grafana/configuration)
- [Adminer setup](https://aney.co.uk/guides/adminer-setup.html)
- [Wordpress reddit](https://www.reddit.com/r/Wordpress/comments/180fe4n/does_using_redis_make_a_big_difference_for_a/)
- [Redis.conf documentation](https://redis-docs.ru/operate/oss_and_stack/management/config/)

### AI usage

Google search AI was used to find resources and explain bugs, ALL CODE WAS MADE BY myself, no AI was used.

## Instructions

### Prerequise

First of all you need the follwoing prerequis:

- [Docker engine installed](https://linuxize.com/post/how-to-install-docker-on-debian-13/)
- [docker compose](https://www.reddit.com/r/docker/comments/1btadto/how_do_i_install_docker_compose/)
- make

### Secrets folder

For the project to work correctly you need to follow the steps bellow.
In this project directory you can see a folder named `secrets.example`
it have many files in it bellow is an explanation of each file:

- `certificate.crt`: this store the certificate used by nginx so that our sit
  is verifiable and secure.
- `user_email.txt`: the email of the user user we want to use with wordpress as root.
- `db_password` and `db_root_password`: the passwords used by mariadb for each user.
- `db_user_email`: the email of the second user used in wordpress.
- `private.key`: the key to athenticate oour certificate.
- `mairadb_port`: the port used to communicate with mariadb MUST be same as the one exposed in [mariadb dockerfile](./srcs/requirements/mariadb/Dockerfile)

You must add those files (you can rename `secrets.example` to `secrets` and just [configure the certificate by following this istruction](https://arie-m-prasetyo.medium.com/local-secure-web-server-with-nginx-and-ssl-125256e7a2f5)

### env

Inside `srcs` there is a file named `.env.example` rename it into `.env` and add the values.
I already put comments inside it so it should be fairly straightforward.

### Command instruction

Once all those step are done, you can run: `make` and it will `build` and `run` the services.You also have the follwoing commands:

- `make down`: stop services
- `make ps`: view the current services process
- `make re`: rebuild everything.
- `make up-service <service_name>`: re lanch that specific service.
- `make build-service <service_name>`: rebuild that service
- `make fclean`: remove all container and images and stats.
- `make create-dir`: create mandatory directory.
- `make stats`: view project stats.

## Project description

### Virtual Machines vs Docker

| Factor         | Docker                                                                          | Virtual Machines                                        |
| -------------- | ------------------------------------------------------------------------------- | ------------------------------------------------------- |
| Memory         | Only use what it needed from host at current time.                              | Once lanched the host lose the resource allocated to VM |
| Startup time   | As it can run a minimal image its startup is like in miliseconds                | Very slow                                               |
| Os flexibility | the image must be depending on the host's kernel                                | Very flexible                                           |
| Portability    | Once it run on someone's machine you can be sure that it works on every machine | Must be specific to hypervisor                          |

### Secrets vs Environment Variables

| Factor   | Secrets                                                                                                              | Environment Variables                                          |
| -------- | -------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------- |
| Security | Can't be viewd by any sort of container inspector as it is injected into the container `/run/secrets/<secrets_name>` | Can be viewd outside the container using `inspect` for example |

View environment using inspect:

```
docker inspect mycontainer --format "{{.Config.Env}}"
```

### Docker Network vs Host Netowrk

As discussed in [this ressource](https://medium.com/@sagar.parkar29/49-understanding-docker-networking-bridge-host-and-none-networks-0a9cf9dbb0f1) we can
extract the following table bellow:

| Factor   | Host Netword                                                                 | Docker Network                                       |
| -------- | ---------------------------------------------------------------------------- | ---------------------------------------------------- |
| Security | No, everyone that has access to the host's network can do whatever they want | Yes, As it is managed by docker in which is isolated |
| Speed    | Yes, outperform docker network                                               | No, slower than host network                         |

### Docker Volumes vs Bind Mounts

As discussed in [this resources](https://rafftechnologies.com/learn/guides/docker-volumes-vs-bind-mounts-production) we can extract the following
table:

| Factor      | Bind Mounts       | Docker volumes    |
| ----------- | ----------------- | ----------------- |
| Manager     | host path mounted | docker managed    |
| Persistency | Persistent        | Host managed file |

![Inception representation](https://github.com/finorak/Inception/blob/main/images/finorak-Inception-diagram.png?raw=true)
