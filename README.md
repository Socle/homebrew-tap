# SGKterm Homebrew tap

Homebrew tap for [SGKterm](https://github.com/Socle/sgkterm), an SSH client, on
macOS 26 or later with Apple silicon.

```sh
brew tap socle/tap
brew trust --tap socle/tap
brew install --cask sgkterm
```

SGKterm then updates itself.

`brew uninstall --zap --cask sgkterm` also moves its settings, its servers and
its vault to the Trash.
