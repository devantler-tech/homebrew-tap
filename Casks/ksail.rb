cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.93"
  sha256 arm:          "8e06bb81fde7e0a02b5e701c7fbd0fe8b5de41a2432fd38fc0779773ba7b29d3",
         arm64_linux:  "cf800e1c553a5faa7838b31268a60faa0a3fe211bf9b19b07f653ab303113adf",
         x86_64_linux: "587c72b691ee743e21ef56152a8a20db6b8844e96719907932e7eea867281e01"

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
