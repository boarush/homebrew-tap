# boarush/tap

Personal [Homebrew tap](https://docs.brew.sh/Taps) for command-line tools and apps.
No packages have been added yet.

## Install

Once the tap is published on GitHub, install a package by its full name:

```sh
brew install boarush/tap/<formula>
brew install --cask boarush/tap/<cask>
```

Alternatively, run `brew tap boarush/tap` once and install packages by name.

## Add a package

Run these commands in the checkout shown by `brew --repo boarush/tap`.
Use a versioned release archive for a formula or an app download for a cask:

```sh
brew create --tap=boarush/tap <release-url>
brew create --tap=boarush/tap --cask <app-url>
```

Edit the generated file in `Formula/` or `Casks/`. For a formula, add a
`test do` block that exercises the installed tool, then check it locally:

```sh
brew audit --strict boarush/tap/<formula>
brew install --build-from-source boarush/tap/<formula>
brew test boarush/tap/<formula>
```

See the [Formula Cookbook](https://docs.brew.sh/Formula-Cookbook) and
[Cask Cookbook](https://docs.brew.sh/Cask-Cookbook).
