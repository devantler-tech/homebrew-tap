# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.227.2"
  sha256 arm:          "56c213584f7d4c1e29e6b4383423a277a9716ff1221fc15dcc12d679ce804be1",
         arm64_linux:  "174e9e8c5826bd26923cff59f0a0e53d14cd8eaba0e8aa9d696f2265d5039c37",
         x86_64_linux: "71353ebad10ca9509ffc0bf78df65fe78cc8a45d0ba8c877cb69fdd701b286f4"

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
