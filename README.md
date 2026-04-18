# homebrew-envlint

Homebrew tap for [envlint](https://github.com/kuni-chan-driven/envlint) — a linter for `.env` files.

## Install

```bash
brew tap kuni-chan-driven/envlint
brew install envlint
```

## What is envlint?

envlint validates `.env` files and reports:
- Duplicate keys
- Empty values (with optional whitelist)
- Whitespace issues
- Invalid line format

```bash
$ envlint .env
.env:8: [no-duplicate-keys] duplicate key "DATABASE_URL" (first defined on line 3)
1 issue(s) found.
```

See the [main repo](https://github.com/kuni-chan-driven/envlint) for full documentation.
