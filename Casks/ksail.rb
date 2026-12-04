cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.1"
  sha256 arm:          "96766a6a15f23cc5a67a5704d9ade4d6185bce41cfea286a852197b47180c7da",
         arm64_linux:  "bbd01fbf17c5c3c647c7dc6086820b7631a6d58dca992d710a68b5874c22ca2f",
         x86_64_linux: "9f2cad33a11f51131fc72f4f3d8a25ea91fe50ba5a5409f4f1d79c168f7165b6"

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
