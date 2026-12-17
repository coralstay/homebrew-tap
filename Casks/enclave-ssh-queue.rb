cask "enclave-ssh-queue" do
  version "0.2.0"
  sha256 "5d1f74df771b620f6261a1eb72239ccbffb563d81a048ffa9e4df085f52914fd"

  url "https://github.com/coralstay/enclave-ssh-queue/releases/download/v#{version}/EnclaveSSHQueue-#{version}-macos-arm64.zip",
      verified: "github.com/coralstay/enclave-ssh-queue/"
  name "Enclave SSH Queue"
  desc "Apple Secure Enclave SSH agent with Touch ID toggle and click-to-approve outbox"
  homepage "https://github.com/coralstay/enclave-ssh-queue"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "EnclaveSSHQueue.app"
  binary "#{appdir}/EnclaveSSHQueue.app/Contents/MacOS/enclave-ssh-queue"

  uninstall quit:      "com.coralstay.enclave-ssh-queue",
            launchctl: "com.coralstay.enclave-ssh-queue"

  zap trash: [
    "~/Library/Application Support/enclave-ssh-queue",
    "~/Library/LaunchAgents/com.coralstay.enclave-ssh-queue.plist",
    "~/Library/Logs/enclave-ssh-queue.log",
  ]

  caveats <<~EOS
    This release is ad-hoc signed with Hardened Runtime (not Apple notarized yet).
    If macOS Gatekeeper blocks launch, run:
      xattr -dr com.apple.quarantine "#{appdir}/EnclaveSSHQueue.app"
    Or install with:
      brew install --cask --no-quarantine coralstay/tap/enclave-ssh-queue
  EOS
end
