# frozen_string_literal: true

cask "ksail" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "7.229.3"
  sha256 arm:          "aabdaa690788ee80bf64bfa08dc8de3c1a0987bb8267837336de3c569c5ec0e9",
         arm64_linux:  "d3c400985bc6576c78c323379971966326b55677b256fb9066433f091aa5e239",
         x86_64_linux: "395206cd8c628f796f92bf42e02d5ecbbe9bba5fe67f18c5ccc887b9ebb405c7"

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
