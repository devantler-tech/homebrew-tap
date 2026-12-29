# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.228.0"
  sha256 arm:          "ef7e3b7f506cf64ee78078cad208f223783ea3944c04eeab9e36737916b3cde6",
         arm64_linux:  "6dc5c40b5cf3d99d0b8cae2aac7f7fd0db015648073cce8aa5a11b50a9aa0a45",
         x86_64_linux: "7da3ab22cceb36999ccd773013045a738370559b99d138204ac50309304ad309"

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
