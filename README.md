# Homebrew Tap for Mobius Hotline server

This repository is a Homebrew Tap for [mobius-hotline-server](https://github.com/jhalter/mobius).

## How do I install these formulae?

`brew install jhalter/mobius-hotline-server/mobius-hotline-server`

Or `brew tap jhalter/mobius-hotline-server` and then `brew install mobius-hotline-server`.

The server is compiled from source during installation, which avoids macOS notarization prompts for downloaded binaries.

## Configuration

On first install, a default configuration is created at:

```
$HOMEBREW_PREFIX/var/mobius/config
```

(`/opt/homebrew/var/mobius/config` on Apple Silicon, `/usr/local/var/mobius/config` on Intel.)

Upgrades and reinstalls never overwrite this directory, so your edits are preserved. See the [Mobius README](https://github.com/jhalter/mobius#server-configuration) for configuration options.

## Running as a service

```
brew services start mobius-hotline-server
```

The service runs with `-config $HOMEBREW_PREFIX/var/mobius/config` and logs to `$HOMEBREW_PREFIX/var/log/mobius-hotline-server.log`.

To run it in the foreground instead:

```
mobius-hotline-server -config "$(brew --prefix)/var/mobius/config"
```

## Updates

New versions of this formula are committed automatically by a release workflow in the [mobius](https://github.com/jhalter/mobius) repository.
