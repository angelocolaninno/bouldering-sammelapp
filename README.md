# ⚠️ Nicht mehr in Benutzung

Dieses Repo ist die alte Version von **Sammelbuch** (Boulder-Jahrestracker).

**Die aktive Version läuft hier:** [angelocolaninno/bouldering-app-mit-db](https://github.com/angelocolaninno/bouldering-app-mit-db) — live unter https://angelocolaninno.github.io/bouldering-app-mit-db/

## Warum zwei Repos?

Hier wurde 2026-07-05 ein Supabase-Cloud-Sync-Versuch gebaut und einen Tag später wieder verworfen (`git revert`). Der eigentliche, funktionierende Cloud-Sync + Login wurde stattdessen in `bouldering-app-mit-db` fertig umgesetzt und ist dort die einzige gepflegte Version.

Dieses Repo bleibt online (GitHub Pages aktiv), weil die alte Live-Seite denselben Browser-Speicher (`localStorage`, gleiche Domain) nutzt wie die neue — es dient aktuell nur noch als Fallback-Zugriffspunkt, falls auf einem Gerät noch nicht auf die neue URL umgestellt wurde. Es wird nicht mehr weiterentwickelt.

**Features, die hier existierten und mittlerweile nach `bouldering-app-mit-db` portiert wurden:** Grade-Tracker, Aktivitäten-Tracker (frei konfigurierbare Sportarten wie Joggen).
