cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.19"
  sha256 arm:          "bbc5799d88837887e754087d1e3ee3e2acd292a8f9e8869db56b79ac28279a0a",
         arm64_linux:  "9d5af6ec05b72d3e0e16dd3ef08ffec4c1ff81f59eca9b2b5c7316980cc361be",
         x86_64_linux: "f075d11dcf896340b3bcd55421f4445610c019926e6dfb56e926e748c18e8e3b"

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
