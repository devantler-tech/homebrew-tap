cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.37"
  sha256 arm:          "c43c2275ed4242f2c562ece05746bef30d5136f9d7aad333043e399abb4ba31f",
         arm64_linux:  "cead810f3f3e6495fbca2c02527fa97f83813072782b446524d3e2d41afd1af4",
         x86_64_linux: "1ac4bf3c44374e44969a085fb7fe24934b31b5c5665ee00a49671c5be1b10944"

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
