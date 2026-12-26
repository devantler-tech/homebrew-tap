# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.75"
  sha256 arm:          "3e51a980ebc50857b706e520cfd6f930e613f590af9e033c3cea9bdc3bb1e3a8",
         arm64_linux:  "41c7582e1f1c31173806f1265472d60e19b8c6400a9fd80b1a78bec6a317ed39",
         x86_64_linux: "6d3bf3a24c3728b5993be67d9fefb4569f2809e0716354ed8656994fb6b2e39a"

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
