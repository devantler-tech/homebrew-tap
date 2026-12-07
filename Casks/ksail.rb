cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.217.22"
  sha256 arm:          "45fd2b36fe520d2ebb3c3c1681604741fc9e5c0548f36865035dc6fbfc2c634f",
         arm64_linux:  "752687ec5b8d718c593333c8ecd30de78ad8f3a724b85e6897a7ec11b5400614",
         x86_64_linux: "56488da2f732cde1d8c64caff986a2acd20a1411d1e47b8121c69b5d325f5cab"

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
