cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.7"
  sha256 arm:          "8837bbb409f571748beaf55530d018c255077b8d2a2b7300da0900c89dc73559",
         arm64_linux:  "6da1d5e0089ae27e76689ad24edb7a4262a41d1879cd1a4fc3c2e1ee8e0f00a6",
         x86_64_linux: "392f4d24e81e0ebbb33b05869d1f07cf42f5d3e265b099bca74718bf6c026c77"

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
