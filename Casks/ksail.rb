# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.99"
  sha256 arm:          "3d9a6e6775fafa6e5d14a39cfdcac9f01132e1e7dc4eb627c8758fdfabf9101f",
         arm64_linux:  "29ae18eaf503f2a0bcbcabb8f5d867f0fd86cec135b125ebf1c47215205ac65a",
         x86_64_linux: "3a27ee6307bc401ce275d33af1f448c5c4b0425f83ed4f5335d640fd2a893b77"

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
