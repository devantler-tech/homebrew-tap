# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.218.25"
  sha256 arm:          "d1e39381bccf6c65aea906bd66d50b217144676f4ef42550f7efcdd2eaecf32f",
         arm64_linux:  "b9804aee4f88d398a3348a027bc75c24d334ecf66a2939098fe8f23c9f38c75e",
         x86_64_linux: "f62ce8c32c4985dae6efef9fd6928ca4bf0d88866e760fba5bff748a87173428"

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
