# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.5"
  sha256 arm:          "468aa6a21104022fc1e5150ac9011bf35be8ca9cd5b801c158ae7131dc65549e",
         arm64_linux:  "dcc2f7ced8b388a5cb10c67b39ada0a28cee9a9c1c3d2b70ee1b3ac979f99a71",
         x86_64_linux: "9e26b280fcf5d2bf77113e91416b910f5ca64d803babb7e6b7073c8c5a8226bf"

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
