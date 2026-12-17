# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.218.18"
  sha256 arm:          "1ef53a6acb8b5d44c92b8ee0362fdbe50b5ad5b65b5c8caf750f86adfdd45aca",
         arm64_linux:  "d3f9098127cb60b6757f1f268c142f1aa00cc10dc7bc7eea2e7b4124068e5d69",
         x86_64_linux: "a3a002f75879d86a2d9e1ee0b2ece1902fdcefa986f7b34cd843b843d0158705"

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
