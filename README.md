# Ampoule-Kit Homebrew tap

| Formula | Command | What it is |
| --- | --- | --- |
| [`ampul`](https://github.com/Ampoule-Kit/ampul) | `ampul` | Portable, containerized developer environments |
| [`nelix`](https://github.com/Ampoule-Kit/nelix) | `nlx` | A text editor for the terminal that works straight after install |

Both work on macOS and Linux, on Arm and x86-64.

## Install

```sh
brew install ampoule-kit/tap/ampul ampoule-kit/tap/nelix
```

Or add the tap once, and use the short names from then on:

```sh
brew tap ampoule-kit/tap
brew trust ampoule-kit/tap
brew install ampul nelix
```

Homebrew asks you to trust any tap that isn't its own. The first way trusts only the
formulae you name.

In a `Brewfile`:

```ruby
tap "ampoule-kit/tap", trusted: true
brew "ampoule-kit/tap/ampul"
brew "ampoule-kit/tap/nelix"
```

`brew upgrade` updates both.

On Linux, ampul needs `libatomic` (on Debian and Ubuntu, `sudo apt install libatomic1`),
and Nelix needs glibc 2.35 or newer.

If you installed either one another way before, remove that copy first, or it may start
instead of this one.

## Maintenance

The formulae install the files of each project's GitHub release. Every hour, the
[Update](.github/workflows/update.yml) workflow looks for new releases, installs and tests
them on macOS and Linux, and commits them to `main`. To release a version, publish it in its
own repository; nothing has to change here. To update at once, run the workflow by hand from
the Actions tab.

- When a release's files are replaced under the same version, the formula gets a new
  `revision`, so that `brew upgrade` installs them.
- If a test fails, nothing is committed, and the next run tries again.
- GitHub turns off scheduled workflows in a public repository after 60 days without a
  commit. Turn it on again in the Actions tab.

To add a project, add its formula to `Formula/`. The updater picks it up if its release has a
`SHA256SUMS` file, and its formula has download URLs like the others.
