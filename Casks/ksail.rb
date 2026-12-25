# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.31"
  sha256 arm:          "c0d0ddd2e8d5c58b0aff3cfd48bf913216b3b344a9a9d6aab3b181e9a9b3585d",
         arm64_linux:  "211e29d3241bcbcf1d92671c78e004c3881b14bf93f7bb6429c62bddcd2a1067",
         x86_64_linux: "6820ecbd5c7a191958394bef2b04491bfbed4d7c98a27d4a5fe54e517ce4c0b8"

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
