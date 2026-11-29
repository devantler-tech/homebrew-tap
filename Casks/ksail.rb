cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.59"
  sha256 arm:          "9d9fda6490eeed72c54ec62e1dc7064e5742c0323d8e3040394f525954907cc5",
         arm64_linux:  "5ac3ec8122642f16f2e041e7af5d10490bc3a4f60505b8666672cc130784f5f4",
         x86_64_linux: "a0b0f62b3a671040d594f66d4e1fbfb2783ed7d7675fb5473d3cb8819897d36d"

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
