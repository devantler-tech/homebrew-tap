# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.218.27"
  sha256 arm:          "8fd015435f190477529ca373e08e5fca4e00342372d3e4b29cb26fbdb9e699a5",
         arm64_linux:  "95af128dfd5fa642d4a3e07747b9e10bdc4a16c187018ad6b0084e46db79fd95",
         x86_64_linux: "a87455632c8dac545da474c63b9ac11b266ba24d06a4a5c28da6f044f07f04a8"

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
