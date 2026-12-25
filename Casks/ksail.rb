# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.24"
  sha256 arm:          "6aa0d22e5f72baa3e4002c19bbd1cba664733f67149cac9393270d966cb9de38",
         arm64_linux:  "f48e985aa55e64df299f168ec3893ca3dac5a0129679525b13ea5a5427d0f75b",
         x86_64_linux: "ff6e8860f74bc6d57b386fd2a34d8d7fb0168e217544918d4e1a49c3da6362f2"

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
