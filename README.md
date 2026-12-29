# KubeDesk

A Kubernetes desktop client for macOS that guards production clusters. This repository holds the finished app and its Homebrew cask. The source is not public.

**1.1.0-rc.5 is a preview, not a stable version.** You need macOS 13.3 or later. The app holds code for Apple silicon and for Intel, and was tested on Apple silicon only.

## Install with Homebrew

```sh
brew tap samiselim/kubedesk
brew trust --cask samiselim/kubedesk/kubedesk-preview
brew install --cask samiselim/kubedesk/kubedesk-preview
```

Homebrew 6 and later needs the line with `trust`. It trusts this one cask. Leave it out if your Homebrew does not know it.

## Install with the disk image

Download `KubeDesk-1.1.0-rc.5-universal.dmg` and its `.sha256` file from [Releases](https://github.com/samiselim/homebrew-kubedesk/releases), then:

```sh
cd ~/Downloads
shasum -a 256 -c KubeDesk-1.1.0-rc.5-universal.dmg.sha256
open KubeDesk-1.1.0-rc.5-universal.dmg
```

Drag KubeDesk onto Applications and eject the image.

## The first start

KubeDesk is signed ad hoc. It has no Apple certificate and is **not notarized**, so macOS refuses the first start. Open **System Settings, Privacy & Security** and choose **Open Anyway** next to KubeDesk. Do not switch Gatekeeper off for it.

```sh
open -na KubeDesk --args --demo   # the demo, without any cluster
open -a KubeDesk                  # your clusters
```

## Known limits

- **Memory grows while the window stays open.** An eight-hour check measured 7.4 MB per hour, the goal is at most 5. Quit and open the app when it matters.
- It was tested with local test clusters only. Start with a cluster that is not production.

## Upgrade and remove

```sh
brew update && brew upgrade --cask samiselim/kubedesk/kubedesk-preview
brew uninstall --cask samiselim/kubedesk/kubedesk-preview
```

Your settings and the audit log stay in `~/Library/Application Support/KubeDesk`, also with `--zap`.

## Privacy

- KubeDesk reads your kubeconfig in place and never changes it. There is no telemetry and no update check.
- It connects to the clusters in your kubeconfig, and starts the sign-in program that your kubeconfig names only after you allow it.
- The AI help is off. If you turn it on, you see the exact text before it is sent to the provider that you chose.

## License

No license to copy, change or pass on KubeDesk is granted here. The licenses of its components are in the app, under Settings, About.

SHA-256 of KubeDesk-1.1.0-rc.5-universal.dmg:

```
c93b6ba2305a7c4f54a2930378a8fffd065a067aaa71e45474f2f1277504d86e
```
