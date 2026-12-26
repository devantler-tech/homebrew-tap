# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.63"
  sha256 arm:          "7192329dbd985f7dde0e8eea0138ccbcaf20fdfbd71e6be9e9aba77d7d7581c8",
         arm64_linux:  "19681a1a746e1b73fffe627118ed5508160825bc488a354a5762a1bb2ecf0c7f",
         x86_64_linux: "84d2c566de5cc1d0163d59209e853903e9ffee5ca488dfb4bd6a3ab0d2d19e47"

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
