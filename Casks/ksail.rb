# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.223.1"
  sha256 arm:          "d6bfffd9f49d995e98817e09073dfe1de1b823167fcf51324139fd76ff67c115",
         arm64_linux:  "dbe821f84eab2609ae42ea351434f3970ff2826e3edcddf85b9ddfc7493aceb0",
         x86_64_linux: "5e06ffe7eca19b5c68539107443f7afeda49dc14ac2ba31094d3f67cdb3011a9"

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
