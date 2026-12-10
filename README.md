# Hairsplit for Homebrew

[Hairsplit](https://hairsplit.com) compares and merges files and folders on the Mac.

```bash
brew install --cask ptlappstogodk/hairsplit/hairsplit
```

This installs the app in `/Applications` and the `hairsplit` command, so `hairsplit a.txt b.txt`
and `git difftool` work from the terminal. `brew upgrade` keeps it up to date, though the app also
updates itself.

The cask is written in the Hairsplit repository (`packaging/homebrew`) and copied here for each release.
