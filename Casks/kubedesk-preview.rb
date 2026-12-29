cask "kubedesk-preview" do
  version "1.1.0-rc.5"
  sha256 "c93b6ba2305a7c4f54a2930378a8fffd065a067aaa71e45474f2f1277504d86e"

  url "https://github.com/samiselim/homebrew-kubedesk/releases/download/v#{version}/KubeDesk-#{version}-universal.dmg"
  name "KubeDesk"
  desc "Kubernetes client that guards production clusters"
  homepage "https://github.com/samiselim/homebrew-kubedesk"

  livecheck do
    skip "Release candidates are published by hand"
  end

  conflicts_with cask: "kubedesk"
  depends_on macos: :ventura

  app "KubeDesk.app"

  uninstall quit: "local.kubedesk.desktop"

  # Settings, the audit log and keys are data of the user. They stay, also with
  # --zap. Only what macOS keeps for the window goes.
  zap trash: [
    "~/Library/Caches/local.kubedesk.desktop",
    "~/Library/WebKit/local.kubedesk.desktop",
  ]

  caveats <<~EOS
    KubeDesk is signed ad hoc. It has no Apple certificate and is not notarized,
    so macOS refuses its first start. To allow it, open System Settings, Privacy
    & Security, and choose Open Anyway next to KubeDesk.

    Needs macOS 13.3 or later. Your settings stay in
      ~/Library/Application Support/KubeDesk
  EOS
end
