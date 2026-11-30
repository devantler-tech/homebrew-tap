cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.69"
  sha256 arm:          "5978e4b4dfa3af9171dd8f94b425d5f2874cd34d652bc95ab7431e21f3be7ac0",
         arm64_linux:  "083b67c0a3eca97759f1ec42882044f77738c9d13c83787ddeae76f450cc626f",
         x86_64_linux: "e8bc3b170943882684b2604969e9b54a19477625c9c1b7a6fec2f570e1528bbf"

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
