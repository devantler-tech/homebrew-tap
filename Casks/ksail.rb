# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.88"
  sha256 arm:          "6f95f2069ac97a42de391d4910c30f4c33d100b3b8368aefb2af1686f964fe86",
         arm64_linux:  "18ba1afd69e0b42cd17d4f6ba5e2d18af9ecbaf3ae5265d219d5dda3074671f5",
         x86_64_linux: "1d2d0a12fa867a1c755bfee2bc8744a111712319c348f76c43b9c1d704cb1dd8"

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
