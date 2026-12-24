# Security

- Never commit tokens, passwords, or private keys from Vicentinos.
- Pre‑commit hook blocks `.env`, db files, keys.
- Keep agent configs sandboxed; each platform gets its own connection.
- Validate all inputs before passing to scripts.
- Log operations; fix dependency versions regularly.
