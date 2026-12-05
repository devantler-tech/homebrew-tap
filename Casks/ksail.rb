cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.8"
  sha256 arm:          "a997ea3b14e5ea1cec4f213342027098cf7f277527ce8bd82d7a68b6ce48ae1a",
         arm64_linux:  "40745e7bb2eaa05841d3b96918f46962c515027d6a6dde1f62e67904b8b1ee60",
         x86_64_linux: "e35ec345306122dd8337e71807932cceaf33a1e76b4575ef991c1197b7a55081"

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
