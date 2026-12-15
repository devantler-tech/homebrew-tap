# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.218.5"
  sha256 arm:          "f5459832fb11a085c76fa87655c13b795f49ca7b79842d31dfcde3810fe7a6e5",
         arm64_linux:  "4574cda5a28bdba082d85f6beddb3de4259c9ab2ba6468c5caf6d03a2f68c60c",
         x86_64_linux: "9551b1c7e2ffb0222ae0ea0844cfa5cc3d31cf08fbd60e65dee51b227abb11ef"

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
