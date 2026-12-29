# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.228.1"
  sha256 arm:          "31d31181feb3c17a9e6aff66c1728c53d8f589a7f50cb4691d08ea8131e6f52a",
         arm64_linux:  "0a795570050f55678f780b53028a273914a549e5271eb1fbe8db32e27d01fef3",
         x86_64_linux: "d91ad2ac761fcb8bfa93fd649a22371d328b7f8dafba43fd36ac90be2921bd6e"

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
