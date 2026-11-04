# Database source

Place the existing, reviewed SQL schema files and migration history from the
local `08-DATABASE/database/` directory in this repository. Preserve migration
order and filenames unless a reviewed migration plan says otherwise.

Recommended layout:

```text
database/
├── schema/
├── migrations/
├── seeds/
└── backups/       # keep private backups out of Git
```

If adopting Supabase CLI migrations, choose one authoritative migration
directory and document the mapping. Do not maintain competing copies of the
same schema as independently editable sources of truth.
