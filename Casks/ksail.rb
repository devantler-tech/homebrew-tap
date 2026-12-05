cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.10"
  sha256 arm:          "58f376d1028c50a16b2acced129736537c5f422779d157aa713dff6119ecc3af",
         arm64_linux:  "d9ca12cafd4c94e74deae42486c576eee19d1de30bc7bfcfbc8a912c6b70d6ec",
         x86_64_linux: "5c3f85960fd7746133322e9719fe335afbef03715d0327c9b8a9e73781612033"

  on_macos do
    depends_on arch: :arm64
  end

  url "https://github.com/devantler-tech/ksail/releases/download/v#{version}/ksail_#{version}_#{os}_#{arch}.tar.gz"
  name "ksail"
  desc "CLI tool to manage Kubernetes clusters and workloads"
  homepage "https://ksail.devantler.tech/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "ksail"
  bash_completion "completions/ksail.bash"
  zsh_completion "completions/ksail.zsh"
  fish_completion "completions/ksail.fish"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/ksail"]
    end
  end

  zap :not_required
end
