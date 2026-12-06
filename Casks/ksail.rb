cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.17"
  sha256 arm:          "291e0c7076c110a8f3e5fdb1e15670fcaf4b3eee304bd309513a7696003a147e",
         arm64_linux:  "ae0c6d7831ce43bf8d6a75f29100d6593da0e4a5fd36f6b452d2e4805f27de3a",
         x86_64_linux: "dcea01e103b9863dc101d363b14bda5509ea2d1ea2dd458b491a060d2b856565"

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
