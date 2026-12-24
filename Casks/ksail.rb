# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.225.4"
  sha256 arm:          "43735d2e017969853afb68172b86f2b36b8291f28be1ce5f6a7cb8ac5e192b15",
         arm64_linux:  "dac595693a9d9f7b74bc0d32d1bf2a92da03906c26151e458caf6e8050cecdb3",
         x86_64_linux: "7b3fa83090208d302f681313d65bf54321fd1ccda7ebc43b1f5b00a7f85918d0"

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
