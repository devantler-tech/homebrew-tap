# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.219.10"
  sha256 arm:          "9358c84f5c033cf56138985f7a0e8def06a5df095e507aeddcf74dfd7024c3a7",
         arm64_linux:  "7c43db6388994d48925601c67c6be94514bae1dad88f1c27f76b058c67f68620",
         x86_64_linux: "233ae7c75f07b7d868efc097ddc174e73d829cbce1dcfce1b1f1da20dcaf2e53"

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
