# EasyPanel API Skill for Claude Code

A [Claude Code](https://docs.anthropic.com/en/docs/claude-code) skill that provides complete tRPC API reference for [EasyPanel](https://easypanel.io) server management.

**250+ validated endpoints** covering every aspect of EasyPanel administration directly from your terminal.

## What is this?

Claude Code supports **skills** -- markdown files that give Claude specialized knowledge about tools and APIs. This skill teaches Claude how to interact with your EasyPanel server via its tRPC API, enabling you to manage your entire infrastructure through natural language.

## What can you do with it?

- **Projects**: Create, inspect, configure, and destroy projects
- **App Services**: Deploy, start/stop/restart, configure sources (Docker image, GitHub, Git, Dockerfile)
- **Databases**: Create and manage PostgreSQL, MySQL, MariaDB, Redis, MongoDB
- **Domains**: Add custom domains with Let's Encrypt SSL, configure routing
- **Ports & Mounts**: Expose ports, manage volume mounts
- **Monitoring**: System stats, CPU/memory/disk usage, per-container metrics
- **Traefik**: Manage reverse proxy configuration
- **Backups**: Database and volume backup management
- **Settings**: Server configuration, Docker cleanup, GitHub integration
- **Users**: Create users, manage API tokens
- **And more**: Cloudflare Tunnels, Middlewares, Certificates, Notifications, Docker Builders, Compose services, WordPress management, DevBox containers

## Installation

### Option 1: Copy to skills directory

```bash
mkdir -p ~/.claude/skills/easypanel-api
curl -o ~/.claude/skills/easypanel-api/SKILL.md \
  https://raw.githubusercontent.com/integralmarketingmx/easypanel-api-skill-for-claude/main/SKILL.md
```

### Option 2: Clone the repo

```bash
git clone https://github.com/integralmarketingmx/easypanel-api-skill-for-claude.git
cp easypanel-api-skill-for-claude/SKILL.md ~/.claude/skills/easypanel-api/SKILL.md
```

## Setup

After installing, store your EasyPanel connection details in a Claude Code memory file:

```bash
# In any project, create a memory file
mkdir -p .claude/memory
cat > .claude/memory/easypanel.md << 'EOF'
---
name: EasyPanel Connection
description: EasyPanel server connection details
type: reference
---

- **EasyPanel URL:** https://your-server-ip:3000
- **EasyPanel auth:** Bearer YOUR_API_TOKEN_HERE
EOF
```

To get your API token: **EasyPanel UI > Settings > Users > Generate API Token**

## Usage Examples

Once installed, just talk to Claude naturally:

```
> List all my EasyPanel projects

> Create a new project called "my-app" with a Node.js service

> Deploy the service "api" in project "my-app"

> Add domain app.example.com to the "web" service with Let's Encrypt SSL

> Show me server CPU and memory usage

> Create a PostgreSQL database for project "my-app"

> What's the storage usage across all services?
```

## How it works

EasyPanel exposes a **tRPC API** at `/api/trpc/`. This skill documents every validated procedure name, HTTP method, and JSON schema so Claude can construct the correct `curl` commands.

Key patterns:
- **GET queries**: `curl -sk "<url>/<procedure>?input=<url-encoded-json>" -H "Authorization: Bearer <token>"`
- **POST mutations**: `curl -sk "<url>/<procedure>" -H "Authorization: Bearer <token>" -d '{"json":{...}}'`
- **Responses**: `{"result":{"data":{"json": <data>}}}` on success

## Validated Endpoints

All 250+ endpoints were tested against a live EasyPanel instance. The skill includes:

| Category | Endpoints | Highlights |
|----------|-----------|------------|
| Projects | 8 | CRUD + env + containers |
| App Services | 23 | Full lifecycle + source config |
| Databases | 50+ | 5 DB types x 10+ operations each |
| Domains | 6 | Full schema for complex domain creation |
| Ports | 5 | TCP/UDP port exposure |
| Mounts | 4 | Volume management |
| Monitoring | 6 | System, storage, per-container stats |
| Settings | 20+ | Server config, Docker, GitHub, SSL |
| Traefik | 6 | Reverse proxy management |
| Backups | 13 | Database + volume backups |
| And more... | 100+ | Notifications, middleware, Cloudflare, etc. |

## v2 vs v1 -- Key Fixes

The original skill (v1) had several incorrect procedure names. All were corrected through live testing:

| v1 (incorrect) | v2 (correct) |
|-----------------|--------------|
| `services.createApp` | `services.app.createService` |
| `services.createPostgres` | `services.postgres.createService` |
| `services.createDomain` | `domains.createDomain` |
| `services.listDomains` | `domains.listDomains` |
| `projects.destroyProject({projectName})` | `projects.destroyProject({name})` |

## Contributing

Found a missing endpoint or incorrect schema? PRs welcome! Test against your EasyPanel instance and include the validated JSON in your PR.

## License

MIT
