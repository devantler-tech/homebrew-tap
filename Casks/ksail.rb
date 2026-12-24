# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.223.9"
  sha256 arm:          "4332c8fcd021f754beda23b0eb0c7ddaf72d8bf80e998d276879624a47ecea0d",
         arm64_linux:  "b3aee79588c4bbd72bd4c835d2b9053b7cb7b589725bc2f0f3782ac4b6992bcd",
         x86_64_linux: "712522a5bfc3f4e6ab03d659e86624891284ddeb03747b10a5c4006142fc8b0b"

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
