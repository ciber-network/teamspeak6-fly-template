# TeamSpeak 6 Server on Fly.io (SQLite)

A dead-simple template for self-hosting a TeamSpeak 6 Server on Fly.io. This template spins up a single-server instance with UDP voice support on port 9987, using SQLite for persistent storage backed by a Fly Volume.

## Features

- UDP voice support on port 9987/udp
- SQLite persistence backed by Fly Volume at `/var/tsserver`
- One-command deployment via `scripts/deploy.sh`
- Region selection via `REGION` environment variable
- Custom app naming via `APP_NAME` environment variable

## Repository Structure

```
.
├── Dockerfile
├── fly.toml.template
├── scripts/
│   └── deploy.sh
├── README.md
├── LICENSE
└── .gitignore
```

## Prerequisites

Before deploying, ensure you have:

1. A Fly.io account - sign up at https://fly.io
2. `flyctl` installed locally:

```bash
curl -L https://fly.io/install.sh | sh
```

3. Authenticate with Fly.io:

```bash
fly auth login
```

## Quick Start

The quickest way to deploy is using the deployment script with default settings:

```bash
./scripts/deploy.sh
```

This script will:
- Create a new Fly.io app (defaults to `teamspeak6-server`)
- Create a 1GB Fly Volume for persistent SQLite storage
- Build and deploy the TeamSpeak 6 container
- Configure UDP on port 9987

By default, the app will be named `teamspeak6-server` and deployed to the `dfw` (Dallas) region. You can override these values using environment variables (see below).

## Deploy with Custom Region

To deploy in a region closer to your players, set the `REGION` environment variable:

```bash
REGION=dfw ./scripts/deploy.sh
REGION=ord ./scripts/deploy.sh
REGION=iad ./scripts/deploy.sh
REGION=lax ./scripts/deploy.sh
```

Choose a region close to your players to reduce latency. Available regions include: `dfw` (Dallas), `ord` (Chicago), `iad` (Ashburn, VA), `lax` (Los Angeles), `sjc` (San Jose), `sea` (Seattle), `fra` (Frankfurt), `ams` (Amsterdam), `lhr` (London), and more.

## Deploy with Custom App Name

Fly.io app names must be:
- Lowercase
- Contain no spaces
- Globally unique across all Fly.io users

If the default `teamspeak6-server` is already taken or you prefer a custom name, set the `APP_NAME` environment variable:

```bash
APP_NAME=my-ts6 REGION=dfw ./scripts/deploy.sh
```

## Connect to Your Server

Once deployed, retrieve your server's public IP address:

```bash
fly ips list -a <your-app-name>
```

Connect using the TeamSpeak 6 client with this connection string format:

```
ts3server://<YOUR_PUBLIC_IP>?port=9987
```

Your server uses UDP port 9987 for voice traffic. Ensure your local network and ISP allow UDP traffic on this port.

## Persistence

This template uses a Fly Volume mounted at `/var/tsserver` to persist the SQLite database. The database file is stored at `/var/tsserver/ts6.sqlite`.

- The volume survives app restarts and redeploys
- Destroying the app without deleting the volume preserves your data
- Destroying the volume permanently deletes all server data (channels, permissions, user data)

## Common Operations

Restart your server:

```bash
fly restart -a <your-app-name>
```

View live logs:

```bash
fly logs -a <your-app-name>
```

Check server status:

```bash
fly status -a <your-app-name>
```

## Troubleshooting

- **App name already exists**: Set a unique `APP_NAME` and redeploy
- **Deployed in wrong region**: Set `REGION` to your preferred region and redeploy
- **Cannot connect to server**: Verify the IP address with `fly ips list`, confirm the app is running, and ensure UDP 9987 is not blocked
- **Server not responding**: Check logs with `fly logs -a <your-app-name>` for errors or startup issues
- **UDP blocked locally**: Some networks and ISPs block UDP traffic; try connecting from a different network (mobile hotspot, etc.)

## Licensing Note

This template is designed for personal self-hosting. If you plan to host TeamSpeak 6 servers commercially or as a paid service for others, review TeamSpeak's licensing terms to ensure compliance.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
