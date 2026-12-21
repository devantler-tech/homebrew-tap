# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.219.6"
  sha256 arm:          "3460e4ac75e326c70c4ed0f507fdffa652b6be39c1631b34595b84a3c650de23",
         arm64_linux:  "0f32ed7a8a26cc1657c684290449828ba503009bdb33691b3cfe4381ad2a8f23",
         x86_64_linux: "b10ea5bd69107791220f3cdeb4fc817f0c64a2fec9b1ea27694b322627046d42"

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
