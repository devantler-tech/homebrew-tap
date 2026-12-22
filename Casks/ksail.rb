# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.219.16"
  sha256 arm:          "d65d0d3ae373ecef522f784c0a6d268d1dd3057d151a2b33cb8af8267ec8846c",
         arm64_linux:  "1610934f2def7b26d041b3b8ac60e336b0ffc58008d5f0bf4fadca1d3a95089b",
         x86_64_linux: "3e858542ade7e3cc3751f1d27b5af3014a70498b1c98ff843d7093f5dc2210d9"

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
