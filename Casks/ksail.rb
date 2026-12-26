# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.69"
  sha256 arm:          "aaa5db43854ebc721d1aca3102f70fc620468a6564cc22e3630d3dde8a6065ae",
         arm64_linux:  "d95f83357da1684f51159a5aaaca2bc8398a7e7473255e7144f8e43ddf1abaa5",
         x86_64_linux: "346e6de573a26db6df3e04bf1a19cc7cf0baeabbdb75abdcebfb8ff97fc9558b"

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
