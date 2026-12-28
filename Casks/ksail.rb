# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.96"
  sha256 arm:          "ab61c14f9c661613cfbb23a6b4c4dd1389a59821447f9b32a4aeefad6cf6aa49",
         arm64_linux:  "805e33fd799eb8ae7f0f4dfbc80707ba9fef1a20b4dc5bc90cf1590438e8f7dc",
         x86_64_linux: "47860af6bff749505fe229daf51173f438d2554af4757b03872965c4054ec6c9"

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
