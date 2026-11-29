cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.216.60"
  sha256 arm:          "3a036305e1f4f653aa5386a7b2ce29a7e28ad2637d16620ad7078ff5aad6aed0",
         arm64_linux:  "cebcd63c6d14a448eb5af878c482f71db0dc529d8e240936d08408e7af590507",
         x86_64_linux: "23cd008618e2d9b0050b393413f50f672d8307bab59613ddad27980b886e4822"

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
