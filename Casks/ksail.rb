# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.55"
  sha256 arm:          "79e1ad4308811974b6c4dd3948b37ff560a4d54c4c3b5521370079820a1ef9a4",
         arm64_linux:  "6fcbb1bcd9a8fd2a6476064ee1efb23dc960846b2b8514f97716a4101f89b3f1",
         x86_64_linux: "31b62485522e2ab26cb5ab3ff43839f2d9a3487a640e252b792e479a090f4dbd"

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
