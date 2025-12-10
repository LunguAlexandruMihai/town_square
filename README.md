# Installation & Running

## 3. Install docker

* macOS: Install Docker Desktop → https://docs.docker.com/desktop/setup/install/mac-install/
* Linux: Install Docker from your distribution’s package manager.

## 2. Clone the repository

```bash
  git clone git@github.com:LunguAlexandruMihai/town_square.git
```

## 3. Enter the project directory

```bash
  cd town_square
```

## 4. Start the application

```bash
  docker-compose build
  docker-compose up -d
```
The entrypoint script will automatically set up the application (create the database, run migrations, and seed initial data).

## 5. Open the app
Visit: http://127.0.0.1:9999

Enjoy exploring the app!

