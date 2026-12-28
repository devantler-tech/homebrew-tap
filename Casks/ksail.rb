# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.110"
  sha256 arm:          "ad6f40a3a57dfe0f879dd55ac139f859a88c251418db0714b4e4771c0fa503ba",
         arm64_linux:  "5a0d05b548b0ad7bf1362b14e2675d4e574ad3ca806e4efab6e3a8483ea38a84",
         x86_64_linux: "01648ef28eb515ae541e5990485141f2ec67b6300d33b695431c84bbe7cf2cf7"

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
