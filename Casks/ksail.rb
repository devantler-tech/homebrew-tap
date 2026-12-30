# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.232.0"
  sha256 arm:          "175f59dacca4fc011a11736d0fc6fb24e13213c485f42ab58b9e3bbb2282e3b5",
         arm64_linux:  "2a9625089ec8786cc5d9bd8c6d5545f7501748c5da172f1cde1d08f8cbb4a26b",
         x86_64_linux: "44b0f3f24b0e66141748a61c20dfc0d4fa22ef6f7e2021c5ae89829d9b754456"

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
