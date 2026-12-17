# homebrew-tap

Homebrew formulae maintained by [jongwan56](https://github.com/jongwan56).

## [bw-agent](https://github.com/jongwan56/bw-agent)

```sh
brew install jongwan56/tap/bw-agent
bw-agent --help
```

If Homebrew asks for trust, review the [formula](Formula/bw-agent.rb), run `brew trust --formula jongwan56/tap/bw-agent` and retry the install.

Homebrew builds the Rust CLI from source and installs the official Bitwarden CLI as a dependency. The bundled skill is at `$(brew --prefix bw-agent)/share/bw-agent/skills/bw-agent`. See the [setup guide](https://github.com/jongwan56/bw-agent#quick-start) for vault configuration and [Node.js instructions](https://github.com/jongwan56/bw-agent#nodejs-wrapper-and-libraries) for the optional passkey helper.

## [mcp-authd](https://github.com/jongwan56/mcp-authd)

```sh
brew install jongwan56/tap/mcp-authd
```
