# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.72"
  sha256 arm:          "6ea88d7f74e170e8db979f736b799b07133ecd2a19130e52d9e9861e2c32fa03",
         arm64_linux:  "6bed15e6d98861bdeed5932d71121d2606913565c29dd5d1d5c0106cb3213cf6",
         x86_64_linux: "ef155fcd0ab1bc8da627703494e66a2c14b9da3d0a3be9c8ae7fc676c296190b"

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
