# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.223.15"
  sha256 arm:          "e6f79884841e73fe1b7dc8045943ee0e2c02a81b1d34e52e4a163ce171ff5196",
         arm64_linux:  "cc81232a47c1b4a54d5df0e82a9fd9b86952cf3f6f03191ff8437a2adc156b94",
         x86_64_linux: "146ff6619bb956f9dafd5b880e88caa3d7cf135b7ac82ec2b409f9b05fce547f"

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
