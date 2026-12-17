# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.218.14"
  sha256 arm:          "4f003749ab361fa9f6eb99a016aaddfe66a1a2d76e47efeae4dc8d1a4f2023f9",
         arm64_linux:  "855acb002125dc8b7c802120836a30910ac7e3db09b8e1e2d93b741a181355a7",
         x86_64_linux: "6690a21c4f5e7e9a3cf4ad05e26ad26d0370552d28b5d6ddac83f8aefe804a90"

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
