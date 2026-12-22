# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.219.7"
  sha256 arm:          "e43d35f5d4f3b893d9d50fe65beeaeea01925d99cfce4aad96f86af8409ee3a5",
         arm64_linux:  "b86ac5881d9883891b58e8ee555276970656e9b49ee2cc360e6d041b9e347d81",
         x86_64_linux: "3d07f96057c2c63bb07dbe7bcb2f68b29c12c8cb9476e78c855b3faf0c620e5c"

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
