cask "enclave-ssh-queue" do
  version "0.5.2"
  sha256 "446ce660279dbb836ea2e5b3cf9eda6ee44c6333c09b273f640820b2b8dd7f8c"

  url "https://github.com/coralstay/enclave-ssh-queue/releases/download/v#{version}/EnclaveSSHQueue-#{version}-macos-arm64.zip"
  name "Enclave SSH Queue"
  desc "Apple Secure Enclave SSH agent with Touch ID toggle, identity module, and outbox"
  homepage "https://github.com/coralstay/enclave-ssh-queue"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "EnclaveSSHQueue.app"
  binary "#{appdir}/EnclaveSSHQueue.app/Contents/MacOS/enclave-ssh-queue"

  uninstall launchctl: "com.coralstay.enclave-ssh-queue",
            quit:      "com.coralstay.enclave-ssh-queue"

  zap trash: [
    "~/Library/Application Support/enclave-ssh-queue",
    "~/Library/LaunchAgents/com.coralstay.enclave-ssh-queue.plist",
    "~/Library/Logs/enclave-ssh-queue.log",
  ]

  caveats <<~EOS
    This release is ad-hoc signed with Hardened Runtime (not Apple notarized yet).
    Remove the quarantine attribute before first launch:
      xattr -dr com.apple.quarantine "#{appdir}/EnclaveSSHQueue.app"
    Then register login autostart and pre-connect git gate if desired:
      "#{appdir}/EnclaveSSHQueue.app/Contents/MacOS/enclave-ssh-queue" autostart install
      "#{appdir}/EnclaveSSHQueue.app/Contents/MacOS/enclave-ssh-queue" gate install
  EOS
end
