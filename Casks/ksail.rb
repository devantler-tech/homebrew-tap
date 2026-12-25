# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.49"
  sha256 arm:          "ef292c20c1341840e48cbbf51c62ed690130e0d35d6c8cab032f23b55ed82ba3",
         arm64_linux:  "251f20807bc04e7be414e4eb4ae03083d3a1de689c5d2177dbd8b2fc4d4e4945",
         x86_64_linux: "519496949e9c2a863b00968bb8c0f63a1366f6d98d32476063d969e76e23756a"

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
