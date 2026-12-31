# USER DOCUMENTATION

<!--toc:start-->
- [USER DOCUMENTATION](#user-documentation)
  - [Start and stop project](#start-and-stop-project)
  - [Services provided by the stack](#services-provided-by-the-stack)
  - [To access the website](#to-access-the-website)
  - [Locate and manage credential](#locate-and-manage-credential)
  - [Services stats](#services-stats)
<!--toc:end-->

## Start and stop project

You have the following command to stop or run the project.
At the root of this project there is file called `Makefile` you just then have to
run the following command:

- `make` or `make up` to run the project (it will automaticaly build the project)
- `make down` to stop the project, next time you `make up` all state are preserved.
- `make fclean`: to clean all data, container and images

> [!WARNING]
> If you `fclean` next time you run the project all state will be wiped, so be carefull!!

## Services provided by the stack

The stack provide service such as wordpress, redis, ftp, and many more all services are stored
inside `srcs/requirements` so that that if you look at content of the folder you
can see what are the services.

With this project you can create your own web from scratch using wordpress by just running
the project and visiting the url `finorako.42.fr`

## To access the website

You have to run the project first run `make up` once it finish
visit `finorako.42.fr` and it will redirect you directly to the websit. You can
also visit `finorako.42.fr/wp-admin` and it will redirect you the wordpress admin and entering
your credential you will be logged in.

## Locate and manage credential

By following the instruction provided in the [README](./README.md) you will be able to set your credential.

## Services stats

You have `make stats` to view the stats of the project. you need to run it the
root of this project. If nothing is shown, it means that the project is not yet running
so you have to run `make up` first. There is also `make ps` if a services keeps on restarting
it means the project isn't running correctly. So you have to check with `make log-service <service_name>` here service_name is the service that keeps on restarting and see what is wrong.
