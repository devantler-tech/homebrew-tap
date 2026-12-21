# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.219.1"
  sha256 arm:          "b747c8c286496baa4c6f28be56ecc0035ff8b7faa638df656c234d14c474d7c4",
         arm64_linux:  "fe008e7e46457f40500f44d606c0f79fba57350fe7e5c637410454cd01b7b22d",
         x86_64_linux: "d8c34a1a49e4e9ac4ed859a574865bfd8a9d7a7968cf77e93b48263f742d66a8"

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
