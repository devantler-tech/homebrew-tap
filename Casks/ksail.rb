cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.11"
  sha256 arm:          "cd35a92ca4c9ee857d5d4f6da78c0befe8ac41fd7ae2e6a42ea602b5b1fd4a37",
         arm64_linux:  "e77349df84953cecab0cef460ac2e5bcbd23c0713a7dff6c0bafee8c843e3cee",
         x86_64_linux: "ae5e364a088184685229640f52619a03565e914fbef7cbcc16464906d037d04e"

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
