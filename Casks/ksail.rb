# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.12"
  sha256 arm:          "bab6bccbef19967082af5904542ec33562624e975eca4ab4d98927fce6417047",
         arm64_linux:  "42b2bae0da973c27b79453601fa544b8a335d1d0477f224cc97322f47c0b881f",
         x86_64_linux: "3fb3defb9ba6caf458c69ca5cd3b52b697779e77d5b2bcebcd4bf462d758a507"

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
