# Setup on Windows
1. Install Git for Windows, SSMS, (optional) VS Code. Docker Desktop only if you want the docker/ part.
2. In SSMS, create `DB_ENSA_Tanger` manually.
3. Run `tanger/01_...sql`, `02_...sql`, ... in numeric order (open file, F5).
4. IMPORTANT: your manual work must end up in the repo. In SSMS:
   right-click the DB > Tasks > Generate Scripts > "Script entire database" > save as .sql
   into `tanger/` (e.g. `tanger/00_database_export.sql`). Re-export after big changes.
5. Commit often: `git add . && git commit -m "tanger: ..."`
