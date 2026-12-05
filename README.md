# homebrew-mdigi
A tap using brew for the administration of macOS applications distributed as binaries
=======
# MatznerDigital Mdigi
## homebrew-mdigi
A tap 4 brew 

## How do I install these formulae?

`brew install matznerdigital/mdigi/<formula/cask>`

Or `brew tap matznerdigital/homebrew-mdigi` and then `brew install <formula/cask>`.

Or, in a `brew bundle` `Brewfile`:

```bash
brew tap "matznerdigital/homebrew-mdigi"
brew trust "matznerdigital/homebrew-mdigi"   # Homebrew 6.x requires trusting non-official taps
brew update
brew install --cask --no-quarantine <cask>
```

### Presenton

```bash
brew install --cask --no-quarantine presenton
```
*(Hinweis: `--no-quarantine` verhindert die macOS-Gatekeeper-Warnung bei nicht-notarisierten Open-Source-Builds.)*

## Aktualisieren

Alle installierten Casks auf den neuesten Stand bringen:

```bash
brew update
brew upgrade --cask --greedy
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
