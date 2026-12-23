# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.223.0"
  sha256 arm:          "58d41b499fbf8d7bb3cc75fc0191396aa44b79654fe4ab2e7bc6205163f2fac9",
         arm64_linux:  "75bc6781a5def875553be0ecf07cf75bc594d9196bac07dc9bca3418e3ed6b36",
         x86_64_linux: "1e652fe548bea9f90160d630cb6d6b6e198b5f6aecef6f8080226b845f724ec5"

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
