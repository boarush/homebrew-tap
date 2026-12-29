# boarush/tap

Personal [Homebrew tap](https://docs.brew.sh/Taps) for command-line tools and apps.

## Blood

Install the [Blood](https://blood-lang.org/) compiler, standard library and
`blood-dev` from the [official releases](https://github.com/anomalyco/blood/releases):

```sh
brew install boarush/tap/blood
blood new hello && cd hello
blood test
blood run
```

Supports Apple Silicon on macOS 15+ with Xcode Command Line Tools, and Linux
on x86-64 or ARM64 with glibc 2.27+. See [upstream requirements](https://github.com/anomalyco/blood#get-started)
for CPU details. Use `brew upgrade boarush/tap/blood` to update the Homebrew installation.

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
