# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.117"
  sha256 arm:          "b8fffa88fdcd6ecc0a848d6d42e74274a951ee2468b3965600eeedbae41fd212",
         arm64_linux:  "cf6f75788ab93bf74860209cd87914ad501e33d3b12ca45747b7aad743794f0d",
         x86_64_linux: "5b1919ae2ac4d1d44670b0e6940f369bf406b05a52dd942230f6c4cd60eeeed0"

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
