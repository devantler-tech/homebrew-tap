# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.223.6"
  sha256 arm:          "f4fcf87c5c92e21b17fa9eabc76e11306f3e3621ffe943428cffcc943e5e6c1a",
         arm64_linux:  "c36ef70a5d5465ae714ec5ab0810de63450111efeb80fe30765eeed5f4ab7c6b",
         x86_64_linux: "50d0bf943bb64f6277fa728639639ffcd45076ca3c8358d50ded110c220aa936"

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
