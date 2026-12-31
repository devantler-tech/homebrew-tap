# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.232.2"
  sha256 arm:          "a4b4a4ac7194125f6d9e087c35979ab0546bd0a48c3b6e5f2bad150314c828f2",
         arm64_linux:  "a031e2c84ad842fec3a67c573ee8d177392a13bafe40fd3e8f4d58185be7974e",
         x86_64_linux: "d07492b8685ee567e266477c82fc2d242faaf9f9a5b08c5966d9147ebe7b1249"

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
