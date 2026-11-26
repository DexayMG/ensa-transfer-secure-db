# Docker (optional)

Purpose: run isolated SQL Server instances without installing anything, so the whole
4-site project can be tested on ONE machine and anyone can reproduce it from GitHub.

## Use (Windows, PowerShell)
```powershell
cd docker
copy .env.example .env      # edit the passwords
docker compose up -d        # Tanger only
docker compose --profile full up -d   # all 4 sites (needs ~8 GB RAM)
docker compose down         # stop (data kept)
docker compose down -v      # stop AND delete data
```
## Connect from SSMS
Server name: `localhost,14331` | Authentication: SQL Server | Login: `sa` | Password: from .env
Options > Connection Properties > tick "Trust server certificate" (lab only).
Ports: Tanger 14331, Berrechid 14332, El Jadida 14333, Central 14334.
