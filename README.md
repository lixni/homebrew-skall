# Skall Homebrew tap

Skall is a minimal Bash-first coding agent harness.

## Install

macOS on Apple Silicon (ARM64). No Rust toolchain required.

```sh
brew install lixni/skall/skall
```

Sign in to the provider of your choice:

```sh
skall auth login openai
# or
skall auth login copilot
```

The first successful login creates a default provider profile if none is configured. Start with `skall`.

## Updates

```sh
brew update
brew upgrade lixni/skall/skall
```

[Releases](https://github.com/lixni/homebrew-skall/releases) · [skall.dev](https://skall.dev/)

This repository contains the distribution formula and release binaries only. SHA-256 checksums and third-party notices accompany the release. The application source repository is private.
