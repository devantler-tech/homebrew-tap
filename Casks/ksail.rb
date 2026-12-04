cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.6"
  sha256 arm:          "af96e7b6a272a3abe62c20c0c0860de5aae5ac65215de3e221280cfba09c142f",
         arm64_linux:  "d73c809c2b9351289bb0a154bc0aa868a7198ea5c43b370611961e0c5a3c1d1a",
         x86_64_linux: "9785f5412c7e0ab6d452854a4115a17047a18799f3937627596ddc548557dbc3"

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
