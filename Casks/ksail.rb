# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.222.0"
  sha256 arm:          "016be4019dc73dae945435b7cd68964345ce1dfb9d83f0cdee9a7503edd196ad",
         arm64_linux:  "c61f3d12a4ae393ca7ecee5fa485f53a7b2f6a9d0308af3128f096302b54dc59",
         x86_64_linux: "2e522b629ca3c3f70036de72e6931ca3b7f5580b3bca0e4da785114a81608173"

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
