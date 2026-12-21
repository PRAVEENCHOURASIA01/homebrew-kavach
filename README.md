# Homebrew tap for Kavach

[Kavach](https://github.com/PRAVEENCHOURASIA01/kavach) runs AI-written code with only the permissions you approve.

```bash
brew install PRAVEENCHOURASIA01/kavach/kavach
```

This installs the three Kavach programs: `kavach`, `kavach-mcp` and `kavach-agent`. They are the prebuilt binaries from the Kavach release, checked against their SHA-256. Builds are available for:

- macOS on Apple silicon and Intel;
- Linux on x86_64 and arm64.

To connect it to Claude Code:

```bash
claude mcp add kavach -- "$(brew --prefix)/bin/kavach-mcp" --root ~/kavach-work
```

For each release, `scripts/homebrew-formula.sh` in the Kavach repository writes `Formula/kavach.rb`. The workflow in this repository installs and tests the formula from this tap on macOS and Linux.
