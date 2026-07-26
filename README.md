# Context Engine Homebrew Tap

This public tap is prepared for Context Engine but is not active yet. The formula will be added only after the immutable
macOS release archives exist and pass native Intel and Apple Silicon validation.

After activation, install Context Engine directly from the organization-owned tap:

```sh
brew install context-engine-app/tap/context-engine
```

After installation, use the short formula name to upgrade or uninstall:

```sh
brew upgrade context-engine
brew uninstall context-engine
```

The formula will install the immutable, versioned macOS archives published by
[`context-engine-app/context-engine-mcp`](https://github.com/context-engine-app/context-engine-mcp/releases). This tap
does not build or publish Homebrew bottles.
