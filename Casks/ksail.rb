# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.104"
  sha256 arm:          "c75322ef524f73e6b6cd84d0d0ed3d4ca66fb98ac9a3675a5bd70eff057edfd5",
         arm64_linux:  "f6ae14b38e2e6eb02b333abcacbdd0a429c977f976693cceee1913f118c1ffac",
         x86_64_linux: "4ce12b27943fe98b265ac3dc7e36c20e3d549258ff68155ce0b0e9985905db4e"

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
