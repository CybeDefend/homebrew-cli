# homebrew-cli

Official Homebrew tap for the [CybeDefend CLI](https://github.com/CybeDefend/cybedefend-cli).

## Installation

```bash
brew tap CybeDefend/cli
brew install cybedefend
```

## Usage

### Login (store credentials once)

```bash
# OAuth browser flow (interactive)
cybedefend login --region eu

# PAT-based login (CI/CD friendly)
cybedefend login --pat <your-pat> --region eu
```

### Run a scan

```bash
cybedefend scan --dir .
```

### Fetch results

```bash
cybedefend results --project-id <project-id>
```

### Logout

```bash
cybedefend logout
```

## Upgrade

```bash
brew upgrade cybedefend
```

## Uninstall

```bash
brew uninstall cybedefend
brew untap CybeDefend/cli
```

## Available versions

| Version | Date |
|---------|------|
| [v2.0.1](https://github.com/CybeDefend/cybedefend-cli/releases/tag/v2.0.1) | February 23, 2026 |

## Supported platforms

| Platform | Architecture |
|----------|-------------|
| macOS | arm64 (Apple Silicon) |
| macOS | amd64 (Intel) |
| Linux | amd64 |

## Links

- [CybeDefend Platform](https://cybedefend.com)
- [CLI Repository](https://github.com/CybeDefend/cybedefend-cli)
- [Documentation](https://docs.cybedefend.com)
