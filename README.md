# Eventra
Link: 
https://marine-brothers-prefix-mileage.trycloudflare.com/
Eventra is a Java 17 JSP/Servlet event registration app. It supports separate general user and organiser sign-ins, saved registrations, and an organiser view of all attendee registrations.

## Roles

- General users create an account through **Create account**, then sign in and register for events. Passwords are stored as salted PBKDF2 hashes.
- Organiser accounts are provisioned from server environment variables. Public sign-up never accepts an organiser role.
- The organiser dashboard lists registrations; a general user sees only their own.

## Run locally with Docker

Install Docker Desktop, open a terminal in this repository, then run:

```powershell
docker compose up --build
```

Open [http://localhost:8081](http://localhost:8081). The local organiser account is:

```text
Email: organizer@eventra.local
Password: ChangeMe-Eventra-Local-2026!
```

Change the local password by setting `EVENTRA_ORGANIZER_PASSWORD` in a `.env` file before the first startup. The default is for local development only. Docker Compose keeps the H2 database in a named volume; `docker compose down -v` deletes it.

## Run without Docker

Install JDK 17 and Maven 3.9+, set the organiser environment variables, then run:

```powershell
$env:EVENTRA_ORGANIZER_NAME = "Eventra Organizer"
$env:EVENTRA_ORGANIZER_EMAIL = "organizer@example.com"
$env:EVENTRA_ORGANIZER_PASSWORD = "use-a-long-local-password"
mvn clean package
```

Deploy `target/ROOT.war` to Apache Tomcat 10.1. Set `EVENTRA_DB_URL` to a persistent H2 file location if you need to keep registrations between restarts. By default, local data is stored in `./data/eventra`.

## Deploy to Render

This repository includes a Render Blueprint (`render.yaml`) and Dockerfile configured for Render's free web service, named `eventra-apeksha-296`. Create a Blueprint from this GitHub repository and set `EVENTRA_ORGANIZER_EMAIL` and a unique, long `EVENTRA_ORGANIZER_PASSWORD` when prompted. After deployment, Render assigns the service a stable `onrender.com` URL. Free services sleep when idle and have an ephemeral filesystem, so user accounts and registrations in the local H2 database can be lost after sleep, restart, or redeploy. Use paid persistent storage or a managed database if you need durable account data.

For another Docker host, build and run the included image, set the organiser variables, and mount persistent storage at `/data`. Do not commit `.env` files or production credentials.
