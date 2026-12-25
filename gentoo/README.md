# Gentoo configs

Kitty, fastfetch, Starship, bash and fish configs for Gentoo. They are separate
from the NixOS files in this repo, which use paths that don't exist on Gentoo.

```bash
./gentoo/install.sh
```

Run it as your normal user. It backs up any file it replaces to
`~/.config-backup-<date>` and doesn't change your login shell.

An existing fastfetch config is kept, because Fastfetch Studio writes to the same
file. To replace it, run `./gentoo/install.sh --fastfetch`.
