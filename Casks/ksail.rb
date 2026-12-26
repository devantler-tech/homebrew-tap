# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.66"
  sha256 arm:          "0bb985f3413b7652652ad36ce67f29e942bf28bfe3384b77e10040c4b1f927a8",
         arm64_linux:  "70929f6d0501b671c734ac0979e75ffa11c5bf01ee9af2dd5c7fbee7272debce",
         x86_64_linux: "f7458883d1e32a7b309f17b57e472ee0cd63c2a47980a96a00508d8185785b1d"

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
