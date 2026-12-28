# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.95"
  sha256 arm:          "5d96e249d61b6d9222f8a3d7bbd34ba61045dd4ffd1191f47219b398bcb4df40",
         arm64_linux:  "10c6c77014278a856b2419a36f099d75fb236d000d3117131a873b3fd9a19bee",
         x86_64_linux: "257f9c91e83233d4c6d3e2d2672d7d5c08f677e1f779950d42f35e1cb806c5fa"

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
