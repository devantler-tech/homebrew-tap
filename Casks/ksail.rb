# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.223.8"
  sha256 arm:          "e001575b28a85ded366e9544ea7a74180dae3bf4367c29ad9688620fdb7eb2fe",
         arm64_linux:  "15bfd1cae0ff57f940e0c20f6269b94e3518db309d3787070ed74d796ef8ace7",
         x86_64_linux: "c9a891ccf4d9a8b1fe19cc932d256cfa6475cdc54a98295e671d21e74224067f"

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
