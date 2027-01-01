# devantler-tech Homebrew tap

Install released devantler-tech tools through [Homebrew](https://brew.sh).
This tap distributes **Casks**: prebuilt binaries and apps, not source-built formulas.
It does not create Kubernetes clusters or deploy the game when you add the tap.

| Cask                                                             | What you get                                  | Platforms declared by the Cask               |
|------------------------------------------------------------------|-----------------------------------------------|----------------------------------------------|
| [bookkeeper](https://github.com/devantler-tech/bookkeeper)     | Supplier invoice import to Numina             | macOS Apple Silicon and Intel; Linux arm64 and amd64 |
| [ksail](https://github.com/devantler-tech/ksail)                 | Kubernetes cluster/workload command-line tool | macOS Apple Silicon; Linux arm64 and amd64   |
| [ksail-desktop](https://github.com/devantler-tech/ksail)         | Native KSail desktop app                      | macOS Apple Silicon                          |
| [world-at-ruin](https://github.com/devantler-tech/world-at-ruin) | World at Ruin desktop game                    | macOS Apple Silicon and Intel, universal app |

Start with an installed Homebrew on a compatible system. World at Ruin needs
macOS 12 on Intel and macOS 13 on Apple Silicon. The KSail desktop app is built for
macOS 11 or newer. Homebrew has its own, newer
[supported-system requirements](https://docs.brew.sh/Installation). This is not
a promise that Homebrew supports every older system the app can run on.
The KSail macOS Casks require Apple Silicon; they do not supply an Intel build.

## Inspect a package first

The first command downloads and registers this public tap in your local Homebrew
installation. Read the [Cask definition](Casks/ksail.rb) before the trust step:
it records trust for this specific Cask, permitting its Ruby code to run with
your user privileges. It does not trust the whole tap. The final command shows
package metadata without installing KSail:

```sh
brew tap devantler-tech/tap
brew trust --cask devantler-tech/tap/ksail
brew info --cask devantler-tech/tap/ksail
```

Success shows the KSail version, homepage and binary artifact. No GitHub login,
cloud credentials or Docker engine is needed for this inspection. Package
information is not proof that an installation or a cluster operation succeeded.
See Homebrew's [tap-trust guide](https://docs.brew.sh/Tap-Trust) for managing or
revoking that recorded trust.

### Check the KSail archive on Apple Silicon

With the GitHub CLI, you can download the archive and check it before trusting or installing the
cask. In an empty directory, use the `version` and `sha256 arm:` values from the
[KSail cask you reviewed](Casks/ksail.rb). This example uses KSail 8.0.0:

```sh
version=8.0.0
checksum=72e93a5c3833d9a7dd8261cdab621256532fc25de085948cd8032331cfa2dbfd
archive="ksail_${version}_darwin_arm64.tar.gz"
gh release download "v${version}" --repo devantler-tech/ksail --pattern "$archive" &&
  printf '%s  %s\n' "$checksum" "$archive" | shasum -a 256 -c
```

Continue with installation only if the archive reports `OK`.

## Install the tool you want

These commands download release artifacts and change your local installation.
Run only the one for the product you intend to install, on a supported platform:

Before installing, inspect the [Cask definitions](Casks/) and each product's release.
On macOS the KSail and World at Ruin Casks remove `com.apple.quarantine` after installation, bypassing the
normal quarantine-triggered Gatekeeper assessment. Consider that side effect and
Homebrew's [security model](https://docs.brew.sh/Homebrew-Security-and-Supply-Chain#casks-have-a-different-trust-model)
before trusting or installing a package.

```sh
brew install --cask devantler-tech/tap/ksail
brew install --cask devantler-tech/tap/ksail-desktop
brew install --cask devantler-tech/tap/world-at-ruin
```

For KSail, `ksail --help` checks the installation without creating a
cluster. Open the desktop apps from Applications. Follow each product's linked
guide for its runtime dependencies and next steps; installing a package does
not prove its backend or every feature is available.

After adding the tap, inspect the [Bookkeeper Cask](Casks/bookkeeper.rb) and trust
it individually. The help command checks the installation without connecting
to a mailbox or Numina.

```sh
brew trust --cask devantler-tech/tap/bookkeeper
brew install --cask devantler-tech/tap/bookkeeper
bookkeeper --help
```

To refresh an existing tap, `brew update` updates your Homebrew/tap metadata;
`brew upgrade --cask devantler-tech/tap/ksail` upgrades that installed product.
These are intentional local changes, not documentation validation commands.

## Documentation

Use `brew help`, `man brew` or [Homebrew's documentation](https://docs.brew.sh)
for package-manager behavior. Report a packaging problem in this tap's
[issues](https://github.com/devantler-tech/homebrew-tap/issues); a product bug
belongs in that product's repository. Sensitive reports use the private route
in [CONTRIBUTING.md](CONTRIBUTING.md).

## Maintenance

To improve the tap, start with [CONTRIBUTING.md](CONTRIBUTING.md).
Casks are updated from each product's latest GitHub release by the scheduled
`bump-casks.yaml` workflow: do not hand-edit versions or checksums. Repository conventions and release-gate details live in
[AGENTS.md](AGENTS.md). The tap is [Apache-2.0 licensed](LICENSE); installed
products have their own licenses.

[Devantler Tech](https://devantler.tech/projects/) maintains this tap. See the
project catalogue for its other tools and examples of its work.
